// Display 16 freshly allocated dumb buffers in turn (legacy SetCrtc), each a
// distinct bright colour, to test whether displayability depends on the
// allocation.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

#define NBUF 16

int main(void)
{
    int fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { perror("open"); return 1; }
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
    if (!conn) { fprintf(stderr, "no connector\n"); return 1; }
    uint32_t w = conn->modes[0].hdisplay, h = conn->modes[0].vdisplay;
    uint32_t crtc = res->crtcs[0];
    drmModeEncoder *enc = conn->encoder_id ? drmModeGetEncoder(fd, conn->encoder_id) : NULL;
    if (enc && enc->crtc_id) crtc = enc->crtc_id;
    if (enc) drmModeFreeEncoder(enc);

    uint32_t fbs[NBUF]; uint32_t *maps[NBUF];
    uint32_t cols[NBUF] = { 0xffff0000, 0xff00ff00, 0xff0000ff, 0xffffff00,
                           0xffff00ff, 0xff00ffff, 0xffffffff, 0xff808080,
                           0xff800000, 0xff008000, 0xff000080, 0xff808000,
                           0xff800080, 0xff008080, 0xffc0c0c0, 0xff404040 };
    for (int i = 0; i < NBUF; i++) {
        struct drm_mode_create_dumb creq = { .width = w, .height = h, .bpp = 32 };
        if (drmIoctl(fd, DRM_IOCTL_MODE_CREATE_DUMB, &creq)) { perror("dumb"); return 1; }
        if (drmModeAddFB(fd, w, h, 24, 32, creq.pitch, creq.handle, &fbs[i])) { perror("addfb"); return 1; }
        struct drm_mode_map_dumb mreq = { .handle = creq.handle };
        drmIoctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &mreq);
        maps[i] = mmap(NULL, creq.size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, mreq.offset);
        for (uint32_t k = 0; k < creq.size / 4; k++) maps[i][k] = cols[i];
    }
    printf("allocated %d buffers, cycling 3 times\n", NBUF); fflush(stdout);
    for (int round = 0; round < 3; round++)
        for (int i = 0; i < NBUF; i++) {
            if (drmModeSetCrtc(fd, crtc, fbs[i], 0, 0, &conn->connector_id, 1, &conn->modes[0]))
                perror("setcrtc");
            usleep(700000);
        }
    return 0;
}
