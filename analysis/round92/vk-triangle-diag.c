// Diagnostic copy of vk-triangle.c: one unbuffered stderr marker per stage,
// with a monotonic (CLOCK_MONOTONIC) timestamp in microseconds.
// No Vulkan call arguments, ordering, synchronisation or rendering behaviour
// is changed relative to vk-triangle.c; the only additions are markers.
//
// Marker list (in execution order, success path):
//   vkCreateInstance ENTER / EXIT result=N
//   vkEnumeratePhysicalDevices ENTER / EXIT result=N count=N
//   vkCreateDevice ENTER / EXIT result=N
//       (ICD-internal sub-stages are bracketed by these two markers; see the
//        PVRDBG lines documented below)
//   vkBeginCommandBuffer ENTER / EXIT result=N
//   vkEndCommandBuffer ENTER / EXIT result=N
//   vkQueueSubmit ENTER / EXIT result=N
//   vkWaitForFences ENTER / EXIT result=N
//   readback vkMapMemory ENTER / EXIT result=N
//   pixel-count ENTER / EXIT nonblack=N red=N green=N blue=N white=N of N
//   teardown vkDestroyFramebuffer
//   teardown vkDeviceWaitIdle ENTER / EXIT result=N
//   teardown vkDestroyDevice
//   DONE                (or "ABORT: ..." if a CHECK failed)
//
// ICD-internal sub-stages (NOT instrumented here - the ICD is not modified):
//   Inside the vkCreateDevice ENTER/EXIT bracket, libvulkan_powervr_mesa.so
//   prints to stderr, in this order:
//     PVRDBG[bridge]: DevmemIntReserveRange2 OK ...   <- HWRT backing alloc
//     PVRDBG[bridge]: DevmemIntMapPMR2 OK ...         <- HWRT backing alloc
//     PVRDBG[bridge]: create_hwrt2 in=... out=... res=... ...  <- RGXCreateHWRTDataSet2
//     PVRDBG[arch]: dummy_rt_init -> N                <- dummy_rt_init result
//   dummy_rt_init prints 0 on success; -3 (VK_ERROR_INITIALIZATION_FAILED)
//   follows the "PM Meta Protected heap is required by
//   RGXCreateHWRTDataSet2()" MESA warning when that heap is unavailable.
#include <vulkan/vulkan.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include <time.h>

#define W 64
#define H 64

#define CHECK(x) do { VkResult r = (x); printf("%-50s -> %d (%s)\n", #x, r, r ? "FAIL" : "ok"); if (r) goto out; } while (0)

/* --- diagnostics: stderr only, never touches Vulkan state --- */
static struct timespec diag_start;
static int diag_started;
static int diag_failed;

static void diag_mark(const char *fmt, ...)
{
    struct timespec now;
    clock_gettime(CLOCK_MONOTONIC, &now);
    if (!diag_started) { diag_start = now; diag_started = 1; }
    long long us = (long long)(now.tv_sec - diag_start.tv_sec) * 1000000LL
                 + (now.tv_nsec - diag_start.tv_nsec) / 1000;
    fprintf(stderr, "[R92] %lld ", us);
    va_list ap;
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fputc('\n', stderr);
    fflush(stderr);
}

/* Same semantics and stdout line as CHECK, plus ENTER/EXIT stderr markers. */
#define DIAG_CHECK(stage, x) do { \
    diag_mark("%s ENTER", stage); \
    VkResult r = (x); \
    diag_mark("%s EXIT result=%d", stage, (int)r); \
    printf("%-50s -> %d (%s)\n", #x, r, r ? "FAIL" : "ok"); \
    if (r) { diag_failed = 1; goto out; } \
} while (0)


static uint32_t find_mem_type(VkPhysicalDevice pd, uint32_t bits, VkMemoryPropertyFlags want)
{
    VkPhysicalDeviceMemoryProperties mp;
    vkGetPhysicalDeviceMemoryProperties(pd, &mp);
    for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
        if ((bits & (1u << i)) && (mp.memoryTypes[i].propertyFlags & want) == want)
            return i;
    return 0;
}

static VkShaderModule load_spv(VkDevice dev, const char *path)
{
    FILE *f = fopen(path, "rb");
    if (!f) { fprintf(stderr, "cannot open %s\n", path); return VK_NULL_HANDLE; }
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    void *code = malloc(sz);
    fread(code, 1, sz, f);
    fclose(f);
    VkShaderModuleCreateInfo ci = {
        .sType = VK_STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO,
        .codeSize = sz,
        .pCode = code,
    };
    VkShaderModule m;
    VkResult r = vkCreateShaderModule(dev, &ci, NULL, &m);
    printf("vkCreateShaderModule(%s) -> %d\n", path, r);
    free(code);
    return r ? VK_NULL_HANDLE : m;
}

int main(int argc, char **argv)
{
    setvbuf(stderr, NULL, _IONBF, 0);
    int clear_only = argc > 1 && !strcmp(argv[1], "clear");
    VkApplicationInfo ai = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO, .pApplicationName = "tri", .apiVersion = VK_API_VERSION_1_0 };
    VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &ai };
    VkInstance inst;
    DIAG_CHECK("vkCreateInstance", vkCreateInstance(&ici, NULL, &inst));

    uint32_t n = 1;
    VkPhysicalDevice pd;
    diag_mark("vkEnumeratePhysicalDevices ENTER");
    VkResult enum_r = vkEnumeratePhysicalDevices(inst, &n, &pd);
    diag_mark("vkEnumeratePhysicalDevices EXIT result=%d count=%u", (int)enum_r, n);
    VkPhysicalDeviceProperties props;
    vkGetPhysicalDeviceProperties(pd, &props);
    printf("device: %s\n", props.deviceName);

    float prio = 1.0f;
    VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex = 0, .queueCount = 1, .pQueuePriorities = &prio };
    VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount = 1, .pQueueCreateInfos = &qci };
    VkDevice dev;
    /* ICD sub-stages (create_hwrt2 / dummy_rt_init) run inside this call. */
    DIAG_CHECK("vkCreateDevice", vkCreateDevice(pd, &dci, NULL, &dev));
    VkQueue q;
    vkGetDeviceQueue(dev, 0, 0, &q);

    /* color target */
    VkImageCreateInfo imgci = {
        .sType = VK_STRUCTURE_TYPE_IMAGE_CREATE_INFO,
        .imageType = VK_IMAGE_TYPE_2D,
        .format = VK_FORMAT_R8G8B8A8_UNORM,
        .extent = { W, H, 1 },
        .mipLevels = 1, .arrayLayers = 1, .samples = VK_SAMPLE_COUNT_1_BIT,
        .tiling = VK_IMAGE_TILING_OPTIMAL,
        .usage = VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT | VK_IMAGE_USAGE_TRANSFER_SRC_BIT,
        .initialLayout = VK_IMAGE_LAYOUT_UNDEFINED,
    };
    VkImage img;
    CHECK(vkCreateImage(dev, &imgci, NULL, &img));
    VkMemoryRequirements mreq;
    vkGetImageMemoryRequirements(dev, img, &mreq);
    VkMemoryAllocateInfo mai = { .sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .allocationSize = mreq.size, .memoryTypeIndex = find_mem_type(pd, mreq.memoryTypeBits, VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT | VK_MEMORY_PROPERTY_HOST_COHERENT_BIT) };
    VkDeviceMemory imgmem;
    CHECK(vkAllocateMemory(dev, &mai, NULL, &imgmem));
    CHECK(vkBindImageMemory(dev, img, imgmem, 0));

    VkImageViewCreateInfo ivci = {
        .sType = VK_STRUCTURE_TYPE_IMAGE_VIEW_CREATE_INFO,
        .image = img, .viewType = VK_IMAGE_VIEW_TYPE_2D,
        .format = VK_FORMAT_R8G8B8A8_UNORM,
        .subresourceRange = { VK_IMAGE_ASPECT_COLOR_BIT, 0, 1, 0, 1 },
    };
    VkImageView view;
    CHECK(vkCreateImageView(dev, &ivci, NULL, &view));

    /* render pass */
    VkAttachmentDescription att = {
        .format = VK_FORMAT_R8G8B8A8_UNORM,
        .samples = VK_SAMPLE_COUNT_1_BIT,
        .loadOp = VK_ATTACHMENT_LOAD_OP_CLEAR,
        .storeOp = VK_ATTACHMENT_STORE_OP_STORE,
        .stencilLoadOp = VK_ATTACHMENT_LOAD_OP_DONT_CARE,
        .stencilStoreOp = VK_ATTACHMENT_STORE_OP_DONT_CARE,
        .initialLayout = VK_IMAGE_LAYOUT_UNDEFINED,
        .finalLayout = VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL,
    };
    VkAttachmentReference ref = { 0, VK_IMAGE_LAYOUT_COLOR_ATTACHMENT_OPTIMAL };
    VkSubpassDescription sub = { .pipelineBindPoint = VK_PIPELINE_BIND_POINT_GRAPHICS, .colorAttachmentCount = 1, .pColorAttachments = &ref };
    VkSubpassDependency dep = {
        .srcSubpass = 0, .dstSubpass = VK_SUBPASS_EXTERNAL,
        .srcStageMask = VK_PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT,
        .dstStageMask = VK_PIPELINE_STAGE_TRANSFER_BIT,
        .srcAccessMask = VK_ACCESS_COLOR_ATTACHMENT_WRITE_BIT,
        .dstAccessMask = VK_ACCESS_TRANSFER_READ_BIT,
    };
    VkRenderPassCreateInfo rpci = { .sType = VK_STRUCTURE_TYPE_RENDER_PASS_CREATE_INFO, .attachmentCount = 1, .pAttachments = &att, .subpassCount = 1, .pSubpasses = &sub, .dependencyCount = 1, .pDependencies = &dep };
    VkRenderPass rp;
    CHECK(vkCreateRenderPass(dev, &rpci, NULL, &rp));

    VkFramebufferCreateInfo fbci = { .sType = VK_STRUCTURE_TYPE_FRAMEBUFFER_CREATE_INFO, .renderPass = rp, .attachmentCount = 1, .pAttachments = &view, .width = W, .height = H, .layers = 1 };
    VkFramebuffer fb;
    CHECK(vkCreateFramebuffer(dev, &fbci, NULL, &fb));

    VkShaderModule vs = load_spv(dev, "tri.vert.spv");
    VkShaderModule fs = load_spv(dev, "tri.frag.spv");
    VkPipelineShaderStageCreateInfo stages[2] = {
        { .sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO, .stage = VK_SHADER_STAGE_VERTEX_BIT, .module = vs, .pName = "main" },
        { .sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO, .stage = VK_SHADER_STAGE_FRAGMENT_BIT, .module = fs, .pName = "main" },
    };
    VkPipelineVertexInputStateCreateInfo vi = { .sType = VK_STRUCTURE_TYPE_PIPELINE_VERTEX_INPUT_STATE_CREATE_INFO };
    VkPipelineInputAssemblyStateCreateInfo ia = { .sType = VK_STRUCTURE_TYPE_PIPELINE_INPUT_ASSEMBLY_STATE_CREATE_INFO, .topology = VK_PRIMITIVE_TOPOLOGY_TRIANGLE_LIST };
    VkViewport vp = { 0, 0, W, H, 0, 1 };
    VkRect2D sc = { { 0, 0 }, { W, H } };
    VkPipelineViewportStateCreateInfo vps = { .sType = VK_STRUCTURE_TYPE_PIPELINE_VIEWPORT_STATE_CREATE_INFO, .viewportCount = 1, .pViewports = &vp, .scissorCount = 1, .pScissors = &sc };
    VkPipelineRasterizationStateCreateInfo rs = { .sType = VK_STRUCTURE_TYPE_PIPELINE_RASTERIZATION_STATE_CREATE_INFO, .polygonMode = VK_POLYGON_MODE_FILL, .cullMode = VK_CULL_MODE_NONE, .frontFace = VK_FRONT_FACE_COUNTER_CLOCKWISE, .lineWidth = 1.0f };
    VkPipelineMultisampleStateCreateInfo ms = { .sType = VK_STRUCTURE_TYPE_PIPELINE_MULTISAMPLE_STATE_CREATE_INFO, .rasterizationSamples = VK_SAMPLE_COUNT_1_BIT };
    VkPipelineColorBlendAttachmentState cba = { .colorWriteMask = 0xf };
    VkPipelineColorBlendStateCreateInfo cb = { .sType = VK_STRUCTURE_TYPE_PIPELINE_COLOR_BLEND_STATE_CREATE_INFO, .attachmentCount = 1, .pAttachments = &cba };
    VkPipelineLayoutCreateInfo plci = { .sType = VK_STRUCTURE_TYPE_PIPELINE_LAYOUT_CREATE_INFO };
    VkPipelineLayout pl;
    CHECK(vkCreatePipelineLayout(dev, &plci, NULL, &pl));
    VkGraphicsPipelineCreateInfo gpci = {
        .sType = VK_STRUCTURE_TYPE_GRAPHICS_PIPELINE_CREATE_INFO,
        .stageCount = 2, .pStages = stages,
        .pVertexInputState = &vi, .pInputAssemblyState = &ia,
        .pViewportState = &vps, .pRasterizationState = &rs,
        .pMultisampleState = &ms, .pColorBlendState = &cb,
        .layout = pl, .renderPass = rp, .subpass = 0,
    };
    VkPipeline pipe;
    if (clear_only) { pipe = VK_NULL_HANDLE; printf("clear-only mode: skipping pipeline\n"); goto record; }
    CHECK(vkCreateGraphicsPipelines(dev, VK_NULL_HANDLE, 1, &gpci, NULL, &pipe));
record:

    /* readback buffer */
    VkBufferCreateInfo bci = { .sType = VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO, .size = W * H * 4, .usage = VK_BUFFER_USAGE_TRANSFER_DST_BIT };
    VkBuffer buf;
    CHECK(vkCreateBuffer(dev, &bci, NULL, &buf));
    vkGetBufferMemoryRequirements(dev, buf, &mreq);
    mai.allocationSize = mreq.size;
    VkDeviceMemory bufmem;
    CHECK(vkAllocateMemory(dev, &mai, NULL, &bufmem));
    CHECK(vkBindBufferMemory(dev, buf, bufmem, 0));

    VkCommandPoolCreateInfo cpci = { .sType = VK_STRUCTURE_TYPE_COMMAND_POOL_CREATE_INFO, .queueFamilyIndex = 0 };
    VkCommandPool pool;
    CHECK(vkCreateCommandPool(dev, &cpci, NULL, &pool));
    VkCommandBufferAllocateInfo cbai = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_ALLOCATE_INFO, .commandPool = pool, .level = VK_COMMAND_BUFFER_LEVEL_PRIMARY, .commandBufferCount = 1 };
    VkCommandBuffer cmd;
    CHECK(vkAllocateCommandBuffers(dev, &cbai, &cmd));

    VkCommandBufferBeginInfo bi = { .sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO };
    DIAG_CHECK("vkBeginCommandBuffer", vkBeginCommandBuffer(cmd, &bi));
    /* Distinctive clear colour: black would make a successful clear
     * indistinguishable from a render that never happened. */
    VkClearValue clear = clear_only
       ? (VkClearValue){ .color = { { 0.25f, 0.5f, 0.75f, 1.0f } } }
       : (VkClearValue){ .color = { { 0, 0, 0, 1 } } };
    VkRenderPassBeginInfo rpbi = { .sType = VK_STRUCTURE_TYPE_RENDER_PASS_BEGIN_INFO, .renderPass = rp, .framebuffer = fb, .renderArea = { { 0, 0 }, { W, H } }, .clearValueCount = 1, .pClearValues = &clear };
    vkCmdBeginRenderPass(cmd, &rpbi, VK_SUBPASS_CONTENTS_INLINE);
    if (pipe) { vkCmdBindPipeline(cmd, VK_PIPELINE_BIND_POINT_GRAPHICS, pipe); vkCmdDraw(cmd, 3, 1, 0, 0); }
    vkCmdEndRenderPass(cmd);
    VkBufferImageCopy region = { .imageSubresource = { VK_IMAGE_ASPECT_COLOR_BIT, 0, 0, 1 }, .imageExtent = { W, H, 1 } };
    vkCmdCopyImageToBuffer(cmd, img, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, buf, 1, &region);
    DIAG_CHECK("vkEndCommandBuffer", vkEndCommandBuffer(cmd));

    VkFenceCreateInfo fci = { .sType = VK_STRUCTURE_TYPE_FENCE_CREATE_INFO };
    VkFence fence;
    CHECK(vkCreateFence(dev, &fci, NULL, &fence));
    VkSubmitInfo si = { .sType = VK_STRUCTURE_TYPE_SUBMIT_INFO, .commandBufferCount = 1, .pCommandBuffers = &cmd };
    DIAG_CHECK("vkQueueSubmit", vkQueueSubmit(q, 1, &si, fence));
    DIAG_CHECK("vkWaitForFences", vkWaitForFences(dev, 1, &fence, VK_TRUE, 10ull * 1000 * 1000 * 1000));

    uint8_t *px;
    DIAG_CHECK("readback vkMapMemory", vkMapMemory(dev, bufmem, 0, VK_WHOLE_SIZE, 0, (void **)&px));
    int nonblack = 0, red = 0, green = 0, blue = 0, white = 0;
    diag_mark("pixel-count ENTER");
    for (int i = 0; i < W * H; i++) {
        uint8_t r = px[i * 4], g = px[i * 4 + 1], b = px[i * 4 + 2];
        if (r || g || b) nonblack++;
        if (r > 200 && g < 80 && b < 80) red++;
        if (g > 200 && r < 80 && b < 80) green++;
        if (b > 200 && r < 80 && g < 80) blue++;
        if (r > 200 && g > 200 && b > 200) white++;
    }
    diag_mark("pixel-count EXIT nonblack=%d red=%d green=%d blue=%d white=%d of %d",
              nonblack, red, green, blue, white, W * H);
    printf("pixels: nonblack=%d red=%d green=%d blue=%d white=%d of %d\n",
           nonblack, red, green, blue, white, W * H);
    printf("center pixel: %d %d %d %d\n", px[(H / 2 * W + W / 2) * 4], px[(H / 2 * W + W / 2) * 4 + 1],
           px[(H / 2 * W + W / 2) * 4 + 2], px[(H / 2 * W + W / 2) * 4 + 3]);
    printf(nonblack > 500 ? "TRIANGLE RENDERED\n" : "NO TRIANGLE\n");
    /* Destroy the device so PVR_DUMP_CTX_STATE can dump the context state
     * buffers after the job has run. The framebuffer must go first or the
     * SPM scratch buffer store trips its teardown assert. */
    diag_mark("teardown vkDestroyFramebuffer");
    vkDestroyFramebuffer(dev, fb, NULL);
    DIAG_CHECK("teardown vkDeviceWaitIdle", vkDeviceWaitIdle(dev));
    diag_mark("teardown vkDestroyDevice");
    vkDestroyDevice(dev, NULL);
out:
    if (diag_failed)
        diag_mark("ABORT: a CHECK failed");
    else
        diag_mark("DONE");
    return 0;
}
