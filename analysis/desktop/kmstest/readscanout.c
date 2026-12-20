// Try to read the current scanout buffer of card0 from a non-master process.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

int main(int argc, char **argv)
{
    int fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { perror("open"); return 1; }
    uint32_t crtc_id = argc > 1 ? strtoul(argv[1], NULL, 0) : 106;
    drmModeCrtc *crtc = drmModeGetCrtc(fd, crtc_id);
    if (!crtc) { perror("getcrtc"); return 1; }
    printf("crtc %u fb_id %u mode %ux%u\n", crtc->crtc_id, crtc->buffer_id,
           crtc->mode.hdisplay, crtc->mode.vdisplay);
    struct drm_mode_fb_cmd fbc = { .fb_id = crtc->buffer_id };
    if (drmIoctl(fd, DRM_IOCTL_MODE_GETFB, &fbc)) { perror("getfb"); return 1; }
    uint64_t fbsize = (uint64_t)fbc.pitch * crtc->mode.vdisplay;
    printf("fb %u handle %u pitch %u bpp %u depth %u size %llu\n", fbc.fb_id,
           fbc.handle, fbc.pitch, fbc.bpp, fbc.depth, (unsigned long long)fbsize);
    struct drm_mode_map_dumb mreq = { .handle = fbc.handle };
    if (drmIoctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &mreq)) { perror("mapdumb"); return 1; }
    printf("mmap offset 0x%llx\n", (unsigned long long)mreq.offset);
    uint8_t *p = mmap(NULL, fbsize, PROT_READ, MAP_SHARED, fd, mreq.offset);
    if (p == MAP_FAILED) { perror("mmap"); return 1; }
    {
        int pm = open("/proc/self/pagemap", O_RDONLY);
        uint64_t minp = ~0ULL, maxp = 0;
        if (pm >= 0) {
            for (uint64_t off = 0; off < fbsize; off += 4096 * 64) {
                uint64_t entry = 0;
                pread(pm, &entry, 8, ((uint64_t)(p + off) / 4096) * 8);
                uint64_t pfn = entry & ((1ULL << 55) - 1);
                if (!pfn) continue;
                uint64_t phys = pfn << 12;
                if (phys < minp) minp = phys;
                if (phys > maxp) maxp = phys;
            }
            printf("phys range: min 0x%llx max 0x%llx\n",
                   (unsigned long long)minp, (unsigned long long)maxp);
            close(pm);
        }
    }
    /* count distinct colours in the first 200 rows */
    unsigned nonzero = 0, nonblack = 0;
    for (unsigned y = 0; y < 200; y++) {
        uint32_t *row = (uint32_t *)(p + (uint64_t)y * fbc.pitch);
        for (unsigned x = 0; x < fbc.pitch / 4; x++) {
            if (row[x]) nonzero++;
            if (row[x] & 0x00ffffff) nonblack++;
        }
    }
    printf("sampled 200 rows: nonzero=%u nonblack=%u first pixels:", nonzero, nonblack);
    for (int i = 0; i < 8; i++) printf(" %08x", ((uint32_t *)p)[i]);
    printf("\n");
    return 0;
}
