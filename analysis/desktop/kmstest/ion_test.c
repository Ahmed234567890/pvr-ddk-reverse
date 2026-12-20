// Allocate an ION dma-buf, fill it from the CPU and scan it out via KMS.
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

#define ION_IOC_MAGIC 'I'
struct ion_allocation_data { uint64_t len; uint32_t heap_id_mask; uint32_t flags; uint32_t fd; uint32_t unused; };
struct ion_heap_data { char name[32]; uint32_t type; uint32_t heap_id; uint32_t r0, r1, r2; };
struct ion_heap_query { uint32_t cnt; uint32_t reserved0; uint64_t heaps; uint32_t r1, r2; };
#define ION_IOC_ALLOC _IOWR(ION_IOC_MAGIC, 0, struct ion_allocation_data)
#define ION_IOC_HEAP_QUERY _IOWR(ION_IOC_MAGIC, 8, struct ion_heap_query)

int main(int argc, char **argv)
{
    int ifd = open("/dev/ion", O_RDWR);
    if (ifd < 0) { perror("open ion"); return 1; }
    struct ion_heap_query q = { 0 };
    if (ioctl(ifd, ION_IOC_HEAP_QUERY, &q)) { perror("heap query count"); return 1; }
    printf("heaps: %u\n", q.cnt);
    struct ion_heap_data heaps[q.cnt];
    memset(heaps, 0, sizeof(heaps));
    q.heaps = (uint64_t)(uintptr_t)heaps;
    if (ioctl(ifd, ION_IOC_HEAP_QUERY, &q)) { perror("heap query"); return 1; }
    for (uint32_t i = 0; i < q.cnt; i++)
        printf("  heap %u: name '%s' type %u id %u\n", i, heaps[i].name, heaps[i].type, heaps[i].heap_id);

    uint32_t mask = argc > 1 ? (uint32_t)strtoul(argv[1], NULL, 0) : 1u;
    struct ion_allocation_data a = { .len = 720ULL * 1600 * 4, .heap_id_mask = mask, .flags = 0 };
    if (ioctl(ifd, ION_IOC_ALLOC, &a)) { perror("ion alloc"); return 1; }
    printf("ion fd %u for mask 0x%x size 0x%llx\n", a.fd, mask, (unsigned long long)a.len);

    void *map = mmap(NULL, a.len, PROT_READ | PROT_WRITE, MAP_SHARED, a.fd, 0);
    if (map == MAP_FAILED) { perror("mmap ion"); return 1; }
    for (uint64_t i = 0; i < a.len / 4; i++) ((uint32_t *)map)[i] = 0xffff0000;

    int fd = open("/dev/dri/card0", O_RDWR);
    if (drmSetMaster(fd)) perror("setmaster");
    drmModeRes *res = drmModeGetResources(fd);
    drmModeConnector *conn = NULL;
    for (int i = 0; i < res->count_connectors; i++) {
        drmModeConnector *c = drmModeGetConnector(fd, res->connectors[i]);
        if (!c) continue;
        if (c->connector_id == 111 && c->connection == DRM_MODE_CONNECTED) { conn = c; break; }
        if (!conn && c->connection == DRM_MODE_CONNECTED && c->count_modes > 0) conn = c;
        else drmModeFreeConnector(c);
    }
    uint32_t crtc = res->crtcs[0];
    drmModeEncoder *enc = conn->encoder_id ? drmModeGetEncoder(fd, conn->encoder_id) : NULL;
    if (enc && enc->crtc_id) crtc = enc->crtc_id;
    uint32_t handle, fb;
    if (drmPrimeFDToHandle(fd, a.fd, &handle)) { perror("prime fd to handle"); return 1; }
    printf("gem handle %u\n", handle);
    uint32_t handles[4] = { handle }, pitches[4] = { 720 * 4 }, offsets[4] = { 0 };
    if (drmModeAddFB2(fd, 720, 1600, 0x34325258 /* XRGB8888 */, handles, pitches, offsets, &fb, 0)) { perror("addfb2"); return 1; }
    printf("fb %u\n", fb);
    if (drmModeSetCrtc(fd, crtc, fb, 0, 0, &conn->connector_id, 1, &conn->modes[0])) { perror("setcrtc"); return 1; }
    printf("setcrtc ok - red should be visible\n"); fflush(stdout);
    sleep(60);
    return 0;
}
