// GPU-2D presenter: X root window -> host-visible staging buffer -> GPU
// transfer copy into an ION dma-buf that is scanned out by KMS.
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <vulkan/vulkan.h>
#include <xf86drm.h>
#include <xf86drmMode.h>
#include <drm_fourcc.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>

#define CHECK(x) do { VkResult r_ = (x); printf("%-56s -> %d (%s)\n", #x, r_, r_ ? "FAIL" : "ok"); fflush(stdout); if (r_) goto out; } while (0)

#define ION_IOC_MAGIC 'I'
struct dma_buf_sync { uint64_t flags; };
#define DMA_BUF_SYNC_READ (1u << 0)
#define DMA_BUF_SYNC_WRITE (1u << 1)
#define DMA_BUF_SYNC_START (0u << 2)
#define DMA_BUF_SYNC_END (1u << 2)
#define DMA_BUF_IOCTL_SYNC _IOW('b', 0, struct dma_buf_sync)
static void ion_cpu_sync(int fd, int start, int rw)
{
    struct dma_buf_sync s = { .flags = (uint64_t)rw | (start ? DMA_BUF_SYNC_START : DMA_BUF_SYNC_END) };
    if (ioctl(fd, DMA_BUF_IOCTL_SYNC, &s)) perror("dma_buf sync");
}
struct ion_allocation_data { uint64_t len; uint32_t heap_id_mask; uint32_t flags; uint32_t fd; uint32_t unused; };
#define ION_IOC_ALLOC _IOWR(ION_IOC_MAGIC, 0, struct ion_allocation_data)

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
    VkResult vkr = VK_ERROR_UNKNOWN;
    VkInstance inst = VK_NULL_HANDLE;
    VkDevice dev = VK_NULL_HANDLE;
    VkQueue q = VK_NULL_HANDLE;
    VkBuffer staging = VK_NULL_HANDLE, imported = VK_NULL_HANDLE;
    VkDeviceMemory st_mem = VK_NULL_HANDLE, im_mem = VK_NULL_HANDLE;
    VkCommandPool pool = VK_NULL_HANDLE;
    VkCommandBuffer cb = VK_NULL_HANDLE;
    VkFence fence = VK_NULL_HANDLE;
    void *st_map = NULL, *ion_map = NULL;
    int ion_fd = -1, card_fd = -1;
    uint32_t fb = 0, gem_handle = 0;
    Display *dpy = NULL;

    const uint32_t w = 720, h = 1600;
    const uint64_t size = (uint64_t)w * h * 4;

    /* ---------------- ION ---------------- */
    int ifd = open("/dev/ion", O_RDWR);
    if (ifd < 0) { perror("open ion"); return 1; }
    struct ion_allocation_data a = { .len = size + 0x1000, .heap_id_mask = 1u, .flags = 0 };
    if (ioctl(ifd, ION_IOC_ALLOC, &a)) { perror("ion alloc"); return 1; }
    ion_fd = a.fd;
    ion_map = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, ion_fd, 0);
    if (ion_map == MAP_FAILED) { perror("mmap ion"); return 1; }
    printf("ION fd %d mapped %p size 0x%llx\n", ion_fd, ion_map, (unsigned long long)size);

    /* ---------------- KMS ---------------- */
    if (!getenv("SKIP_KMS")) {
    card_fd = open("/dev/dri/card0", O_RDWR | O_CLOEXEC);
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
    uint32_t crtc = res->crtcs[0];
    drmModeEncoder *enc = conn->encoder_id ? drmModeGetEncoder(card_fd, conn->encoder_id) : NULL;
    if (enc && enc->crtc_id) crtc = enc->crtc_id;
    if (enc) drmModeFreeEncoder(enc);
    if (drmPrimeFDToHandle(card_fd, ion_fd, &gem_handle)) { perror("prime fd to handle"); return 1; }
    uint32_t handles[4] = { gem_handle }, pitches[4] = { w * 4 }, offsets[4] = { 0 };
    if (drmModeAddFB2(card_fd, w, h, DRM_FORMAT_XRGB8888, handles, pitches, offsets, &fb, 0)) { perror("addfb2"); return 1; }
    if (drmModeSetCrtc(card_fd, crtc, fb, 0, 0, &conn->connector_id, 1, &conn->modes[0])) { perror("setcrtc"); return 1; }
    printf("KMS: crtc %u fb %u handle %u\n", crtc, fb, gem_handle);
    }

    /* ---------------- Vulkan ---------------- */
    VkApplicationInfo ai = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO,
                             .pApplicationName = "vk_ion_present", .apiVersion = VK_API_VERSION_1_0 };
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

    /* imported buffer */
    VkExternalMemoryBufferCreateInfo ext = { .sType = VK_STRUCTURE_TYPE_EXTERNAL_MEMORY_BUFFER_CREATE_INFO,
                                             .handleTypes = VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT };
    VkBufferCreateInfo bci = { .sType = VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO, .size = size,
                               .usage = VK_BUFFER_USAGE_TRANSFER_DST_BIT,
                               .sharingMode = VK_SHARING_MODE_EXCLUSIVE, .pNext = &ext };
    CHECK(vkCreateBuffer(dev, &bci, NULL, &imported));
    VkMemoryRequirements mr;
    vkGetBufferMemoryRequirements(dev, imported, &mr);
    VkMemoryFdPropertiesKHR fdprops = { .sType = VK_STRUCTURE_TYPE_MEMORY_FD_PROPERTIES_KHR };
    PFN_vkGetMemoryFdPropertiesKHR pfn_fd_props =
        (PFN_vkGetMemoryFdPropertiesKHR)vkGetDeviceProcAddr(dev, "vkGetMemoryFdPropertiesKHR");
    if (pfn_fd_props) {
        VkResult fr = pfn_fd_props(dev, VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT, ion_fd, &fdprops);
        printf("vkGetMemoryFdPropertiesKHR -> %d memoryTypeBits=0x%x\n", fr, fdprops.memoryTypeBits);
        if (fr == VK_SUCCESS) mr.memoryTypeBits &= fdprops.memoryTypeBits;
    }
    VkImportMemoryFdInfoKHR imp = { .sType = VK_STRUCTURE_TYPE_IMPORT_MEMORY_FD_INFO_KHR,
                                    .handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_DMA_BUF_BIT_EXT,
                                    .fd = ion_fd };
    VkMemoryAllocateInfo mai = { .sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .allocationSize = mr.size,
                                 .memoryTypeIndex = find_mem_type(pd, mr.memoryTypeBits,
                                                                  VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT),
                                 .pNext = &imp };
    if (mai.memoryTypeIndex == UINT32_MAX)
        mai.memoryTypeIndex = find_mem_type(pd, mr.memoryTypeBits, 0);
    printf("import size 0x%llx typeBits 0x%x\n", (unsigned long long)mr.size, mr.memoryTypeBits);
    {
        VkPhysicalDeviceMemoryProperties mp;
        vkGetPhysicalDeviceMemoryProperties(pd, &mp);
        for (uint32_t t = 0; t < mp.memoryTypeCount; t++)
            printf("  mem type %u: flags 0x%x heap %u%s\n", t, mp.memoryTypes[t].propertyFlags,
                   mp.memoryTypes[t].heapIndex, (mr.memoryTypeBits & (1u << t)) ? " (allowed)" : "");
        VkResult ar = VK_ERROR_UNKNOWN;
        for (uint32_t t = 0; t < mp.memoryTypeCount && ar != VK_SUCCESS; t++) {
            if (!(mr.memoryTypeBits & (1u << t))) continue;
            mai.memoryTypeIndex = t;
            ar = vkAllocateMemory(dev, &mai, NULL, &im_mem);
            printf("  vkAllocateMemory type %u -> %d\n", t, ar);
        }
        if (ar != VK_SUCCESS) { vkr = ar; goto out; }
    }
    CHECK(vkBindBufferMemory(dev, imported, im_mem, 0));

    /* staging buffer */
    VkBufferCreateInfo sbci = { .sType = VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO, .size = size,
                                .usage = VK_BUFFER_USAGE_TRANSFER_SRC_BIT | VK_BUFFER_USAGE_TRANSFER_DST_BIT, .sharingMode = VK_SHARING_MODE_EXCLUSIVE };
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

    /* ---------------- X ---------------- */
    dpy = XOpenDisplay(dpy_name);
    if (!dpy) { fprintf(stderr, "cannot open %s\n", dpy_name); goto out; }
    int scr = DefaultScreen(dpy);
    int xw = DisplayWidth(dpy, scr), xh = DisplayHeight(dpy, scr);
    if (xw > (int)w) xw = w;
    if (xh > (int)h) xh = h;
    Window root = RootWindow(dpy, scr);
    printf("X %s %dx%d, presenting\n", dpy_name, xw, xh); fflush(stdout);

    /* One-shot check: can the GPU write the imported buffer, and can the
     * GPU read it back? */
    {
        VkCommandBufferBeginInfo bi0 = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO };
        VkSubmitInfo si0 = { .sType = VK_STRUCTURE_TYPE_SUBMIT_INFO, .commandBufferCount = 1, .pCommandBuffers = &cb };
        ion_cpu_sync(ion_fd, 1, DMA_BUF_SYNC_WRITE);
        ((uint32_t *)ion_map)[0] = 0xff112233u;
        ((uint32_t *)ion_map)[1] = 0xff445566u;
        ion_cpu_sync(ion_fd, 0, DMA_BUF_SYNC_WRITE);
        ((uint32_t *)st_map)[0] = 0xdeadbeefu;
        ((uint32_t *)st_map)[1] = 0xdeadbeefu;
        /* control: can the GPU fill the staging buffer at all? */
        vkResetCommandBuffer(cb, 0);
        VkResult cr = vkBeginCommandBuffer(cb, &bi0);
        vkCmdFillBuffer(cb, staging, 0, 8, 0xcafebabeu);
        cr |= vkEndCommandBuffer(cb);
        cr |= vkQueueSubmit(q, 1, &si0, fence);
        cr |= vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        vkResetFences(dev, 1, &fence);
        cr |= vkQueueWaitIdle(q);
        printf("control GPU fill of staging: %08x %08x (expect cafebabe), result %d\n",
               ((uint32_t *)st_map)[0], ((uint32_t *)st_map)[1], cr);
        ((uint32_t *)st_map)[0] = 0xdeadbeefu;
        ((uint32_t *)st_map)[1] = 0xdeadbeefu;
        vkResetCommandBuffer(cb, 0);
        VkResult rr = vkBeginCommandBuffer(cb, &bi0);
        VkBufferCopy r1 = { .size = 16 };
        vkCmdCopyBuffer(cb, imported, staging, 1, &r1);
        rr |= vkEndCommandBuffer(cb);
        rr |= vkQueueSubmit(q, 1, &si0, fence);
        rr |= vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        vkResetFences(dev, 1, &fence);
        printf("readback submit chain result %d\n", rr);
        printf("GPU read of ion: %08x %08x (expect ff112233 ff445566)\n",
               ((uint32_t *)st_map)[0], ((uint32_t *)st_map)[1]);
        vkResetCommandBuffer(cb, 0);
        VkResult fr = vkBeginCommandBuffer(cb, &bi0);
        vkCmdFillBuffer(cb, imported, 0, size, 0xff00ff00u);
        fr |= vkEndCommandBuffer(cb);
        fr |= vkQueueSubmit(q, 1, &si0, fence);
        fr |= vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        vkResetFences(dev, 1, &fence);
        printf("fill submit chain result %d\n", fr);
        ion_cpu_sync(ion_fd, 1, DMA_BUF_SYNC_READ);
        printf("after GPU fill: ion[0]=%08x (expect ff00ff00)\n",
               ((uint32_t *)ion_map)[0]);
        ion_cpu_sync(ion_fd, 0, DMA_BUF_SYNC_READ);
        vkBeginCommandBuffer(cb, &bi0);
        VkBufferCopy r2 = { .size = 16 };
        vkCmdCopyBuffer(cb, imported, staging, 1, &r2);
        vkEndCommandBuffer(cb);
        vkQueueSubmit(q, 1, &si0, fence);
        vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        vkResetFences(dev, 1, &fence);
        printf("GPU readback of imported buffer: %08x (expect ff00ff00)\n",
               ((uint32_t *)st_map)[0]);
        fflush(stdout);
    }

    for (;;) {
        XImage *img = XGetImage(dpy, root, 0, 0, xw, xh, AllPlanes, ZPixmap);
        if (!img) { fprintf(stderr, "XGetImage failed\n"); break; }
        for (int y = 0; y < xh; y++)
            memcpy((uint8_t *)st_map + (uint64_t)y * w * 4,
                   (uint8_t *)img->data + (uint64_t)y * img->bytes_per_line,
                   (size_t)xw * 4);
        XDestroyImage(img);

        vkResetCommandBuffer(cb, 0);
        VkCommandBufferBeginInfo bi = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO };
        vkBeginCommandBuffer(cb, &bi);
        VkBufferCopy region = { .size = size };
        vkCmdCopyBuffer(cb, staging, imported, 1, &region);
        vkEndCommandBuffer(cb);
        VkSubmitInfo si = { .sType = VK_STRUCTURE_TYPE_SUBMIT_INFO, .commandBufferCount = 1, .pCommandBuffers = &cb };
        VkResult sr = vkQueueSubmit(q, 1, &si, fence);
        if (sr) printf("vkQueueSubmit -> %d\n", sr);
        sr = vkWaitForFences(dev, 1, &fence, VK_TRUE, 1000000000ULL);
        if (sr) printf("vkWaitForFences -> %d\n", sr);
        vkResetFences(dev, 1, &fence);
        usleep(100000);
    }

    vkr = VK_SUCCESS;
out:
    return vkr == VK_SUCCESS ? 0 : 1;
}
