// GPU-2D presenter: copy an X server's root window into a Vulkan buffer that
// is exported as a dma-buf and scanned out by the KMS display, so the blit is
// done by the GPU transfer engine instead of the CPU.
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <vulkan/vulkan.h>
#include <xf86drm.h>
#include <xf86drmMode.h>
#include <drm_fourcc.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>

#define CHECK(x) do { VkResult r_ = (x); printf("%-56s -> %d (%s)\n", #x, r_, r_ ? "FAIL" : "ok"); fflush(stdout); if (r_) goto out; } while (0)

static uint32_t find_mem_type(VkPhysicalDevice pd, uint32_t bits, VkMemoryPropertyFlags want)
{
    VkPhysicalDeviceMemoryProperties mp;
    vkGetPhysicalDeviceMemoryProperties(pd, &mp);
    for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
        if ((bits & (1u << i)) && (mp.memoryTypes[i].propertyFlags & want) == want)
            return i;
    return UINT32_MAX;
}

int main(int argc, char **argv)
{
    const char *dpy_name = argc > 1 ? argv[1] : ":1";
    VkResult vkr = VK_SUCCESS;
    VkInstance inst = VK_NULL_HANDLE;
    VkDevice dev = VK_NULL_HANDLE;
    VkQueue q = VK_NULL_HANDLE;
    VkBuffer staging = VK_NULL_HANDLE, scanout = VK_NULL_HANDLE;
    VkDeviceMemory st_mem = VK_NULL_HANDLE, sc_mem = VK_NULL_HANDLE;
    VkCommandPool pool = VK_NULL_HANDLE;
    VkCommandBuffer cb = VK_NULL_HANDLE;
    VkFence fence = VK_NULL_HANDLE;
    void *st_map = NULL;
    int dmabuf_fd = -1;
    int card_fd = -1;
    uint32_t fb = 0, gem_handle = 0;
    Display *dpy = NULL;
    XImage *img = NULL;

    /* ---------------- KMS ---------------- */
    card_fd = open("/dev/dri/card0", O_RDWR | O_CLOEXEC);
    if (card_fd < 0) { perror("open card0"); return 1; }
    if (drmSetMaster(card_fd)) perror("setmaster");
    drmModeRes *res = drmModeGetResources(card_fd);
    drmModeConnector *conn = NULL;
    for (int i = 0; i < res->count_connectors; i++) {
        drmModeConnector *c = drmModeGetConnector(card_fd, res->connectors[i]);
        if (!c) continue;
        if (c->connector_id == 111 && c->connection == DRM_MODE_CONNECTED) { conn = c; break; }
        if (!conn && c->connection == DRM_MODE_CONNECTED && c->count_modes > 0) conn = c;
        else drmModeFreeConnector(c);
    }
    if (!conn) { fprintf(stderr, "no connector\n"); return 1; }
    uint32_t w = conn->modes[0].hdisplay, h = conn->modes[0].vdisplay;
    uint32_t crtc = res->crtcs[0];
    drmModeEncoder *enc = conn->encoder_id ? drmModeGetEncoder(card_fd, conn->encoder_id) : NULL;
    if (enc && enc->crtc_id) crtc = enc->crtc_id;
    if (enc) drmModeFreeEncoder(enc);
    printf("KMS connector %u crtc %u mode %ux%u\n", conn->connector_id, crtc, w, h);

    /* ---------------- Vulkan ---------------- */
    VkApplicationInfo ai = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO,
                             .pApplicationName = "vk_present", .apiVersion = VK_API_VERSION_1_0 };
    VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &ai };
    CHECK(vkCreateInstance(&ici, NULL, &inst));
    uint32_t n = 1;
    VkPhysicalDevice pd;
    vkEnumeratePhysicalDevices(inst, &n, &pd);
    float prio = 1.0f;
    VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO,
                                    .queueFamilyIndex = 0, .queueCount = 1, .pQueuePriorities = &prio };
    const char *dev_exts[] = { VK_KHR_EXTERNAL_MEMORY_FD_EXTENSION_NAME,
                               VK_EXT_EXTERNAL_MEMORY_DMA_BUF_EXTENSION_NAME };
    VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO,
                               .queueCreateInfoCount = 1, .pQueueCreateInfos = &qci,
                               .enabledExtensionCount = 2, .ppEnabledExtensionNames = dev_exts };
    CHECK(vkCreateDevice(pd, &dci, NULL, &dev));
    vkGetDeviceQueue(dev, 0, 0, &q);
    PFN_vkGetMemoryFdKHR pfn_get_fd = (PFN_vkGetMemoryFdKHR)vkGetDeviceProcAddr(dev, "vkGetMemoryFdKHR");
    if (!pfn_get_fd) { printf("vkGetMemoryFdKHR missing\n"); goto out; }

    const uint64_t size = (uint64_t)w * h * 4;

    /* scanout buffer, exportable as dma-buf */
    VkExternalMemoryBufferCreateInfo ext = { .sType = VK_STRUCTURE_TYPE_EXTERNAL_MEMORY_BUFFER_CREATE_INFO,
                                             .handleTypes = VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT };
    VkBufferCreateInfo bci = { .sType = VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO, .size = size,
                               .usage = VK_BUFFER_USAGE_TRANSFER_DST_BIT,
                               .sharingMode = VK_SHARING_MODE_EXCLUSIVE, .pNext = &ext };
    CHECK(vkCreateBuffer(dev, &bci, NULL, &scanout));
    VkMemoryRequirements mr;
    vkGetBufferMemoryRequirements(dev, scanout, &mr);
    VkMemoryDedicatedAllocateInfo ded = { .sType = VK_STRUCTURE_TYPE_MEMORY_DEDICATED_ALLOCATE_INFO, .buffer = scanout };
    VkExportMemoryAllocateInfo exp = { .sType = VK_STRUCTURE_TYPE_EXPORT_MEMORY_ALLOCATE_INFO,
                                      .handleTypes = VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT, .pNext = &ded };
    VkMemoryAllocateInfo mai = { .sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .allocationSize = mr.size,
                                 .memoryTypeIndex = find_mem_type(pd, mr.memoryTypeBits, VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT),
                                 .pNext = &exp };
    if (mai.memoryTypeIndex == UINT32_MAX) { printf("no device-local memory type\n"); goto out; }
    CHECK(vkAllocateMemory(dev, &mai, NULL, &sc_mem));
    CHECK(vkBindBufferMemory(dev, scanout, sc_mem, 0));
    VkMemoryGetFdInfoKHR fdinfo = { .sType = VK_STRUCTURE_TYPE_MEMORY_GET_FD_INFO_KHR,
                                   .memory = sc_mem,
                                   .handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT };
    CHECK(pfn_get_fd(dev, &fdinfo, &dmabuf_fd));
    printf("scanout dma-buf fd %d size 0x%llx\n", dmabuf_fd, (unsigned long long)size);

    /* staging buffer */
    VkBufferCreateInfo sbci = { .sType = VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO, .size = size,
                                .usage = VK_BUFFER_USAGE_TRANSFER_SRC_BIT, .sharingMode = VK_SHARING_MODE_EXCLUSIVE };
    CHECK(vkCreateBuffer(dev, &sbci, NULL, &staging));
    vkGetBufferMemoryRequirements(dev, staging, &mr);
    mai = (VkMemoryAllocateInfo){ .sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .allocationSize = mr.size,
                                  .memoryTypeIndex = find_mem_type(pd, mr.memoryTypeBits,
                                                                   VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT | VK_MEMORY_PROPERTY_HOST_COHERENT_BIT) };
    CHECK(vkAllocateMemory(dev, &mai, NULL, &st_mem));
    CHECK(vkBindBufferMemory(dev, staging, st_mem, 0));
    CHECK(vkMapMemory(dev, st_mem, 0, VK_WHOLE_SIZE, 0, &st_map));

    VkCommandPoolCreateInfo pci = { .sType = VK_STRUCTURE_TYPE_COMMAND_POOL_CREATE_INFO, .queueFamilyIndex = 0 };
    CHECK(vkCreateCommandPool(dev, &pci, NULL, &pool));
    VkCommandBufferAllocateInfo cbai = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_ALLOCATE_INFO,
                                        .commandPool = pool, .level = VK_COMMAND_BUFFER_LEVEL_PRIMARY, .commandBufferCount = 1 };
    CHECK(vkAllocateCommandBuffers(dev, &cbai, &cb));
    VkFenceCreateInfo fci = { .sType = VK_STRUCTURE_TYPE_FENCE_CREATE_INFO };
    CHECK(vkCreateFence(dev, &fci, NULL, &fence));

    /* ---------------- KMS fb from the dma-buf ---------------- */
    if (drmPrimeFDToHandle(card_fd, dmabuf_fd, &gem_handle)) { perror("prime fd to handle"); goto out; }
    uint32_t handles[4] = { gem_handle, 0, 0, 0 };
    uint32_t pitches[4] = { w * 4, 0, 0, 0 };
    uint32_t offsets[4] = { 0, 0, 0, 0 };
    if (drmModeAddFB2(card_fd, w, h, DRM_FORMAT_XRGB8888, handles, pitches, offsets, &fb, 0)) {
        perror("addfb2"); goto out;
    }
    printf("KMS fb %u from dma-buf handle %u\n", fb, gem_handle);
    if (drmModeSetCrtc(card_fd, crtc, fb, 0, 0, &conn->connector_id, 1, &conn->modes[0])) {
        perror("setcrtc"); goto out;
    }

    /* ---------------- X ---------------- */
    dpy = XOpenDisplay(dpy_name);
    if (!dpy) { fprintf(stderr, "cannot open %s\n", dpy_name); goto out; }
    int scr = DefaultScreen(dpy);
    int xw = DisplayWidth(dpy, scr), xh = DisplayHeight(dpy, scr);
    printf("X %s %dx%d\n", dpy_name, xw, xh);
    if (xw > (int)w) xw = w;
    if (xh > (int)h) xh = h;
    Window root = RootWindow(dpy, scr);

    for (;;) {
        img = XGetImage(dpy, root, 0, 0, xw, xh, AllPlanes, ZPixmap);
        if (!img) { fprintf(stderr, "XGetImage failed\n"); break; }
        for (int y = 0; y < xh; y++)
            memcpy((uint8_t *)st_map + (uint64_t)y * w * 4,
                   (uint8_t *)img->data + (uint64_t)y * img->bytes_per_line,
                   (size_t)xw * 4);
        XDestroyImage(img);
        img = NULL;

        vkResetCommandBuffer(cb, 0);
        VkCommandBufferBeginInfo bi = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO };
        vkBeginCommandBuffer(cb, &bi);
        VkBufferCopy region = { .size = size };
        vkCmdCopyBuffer(cb, staging, scanout, 1, &region);
        vkEndCommandBuffer(cb);
        VkSubmitInfo si = { .sType = VK_STRUCTURE_TYPE_SUBMIT_INFO, .commandBufferCount = 1, .pCommandBuffers = &cb };
        vkQueueSubmit(q, 1, &si, fence);
        vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        vkResetFences(dev, 1, &fence);
        usleep(100000);
    }

out:
    return vkr == VK_SUCCESS ? 0 : 1;
}
