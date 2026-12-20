// Legacy KMS test: drmModeSetCrtc + dumb buffer, cycling opaque colours.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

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
    printf("connector %u crtc %u mode %ux%u\n", conn->connector_id, crtc, w, h);

    struct drm_mode_create_dumb creq = { .width = w, .height = h, .bpp = 32 };
    if (drmIoctl(fd, DRM_IOCTL_MODE_CREATE_DUMB, &creq)) { perror("dumb"); return 1; }
    uint32_t fb;
    if (drmModeAddFB(fd, w, h, 24, 32, creq.pitch, creq.handle, &fb)) { perror("addfb"); return 1; }
    struct drm_mode_map_dumb mreq = { .handle = creq.handle };
    drmIoctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &mreq);
    uint32_t *map = mmap(NULL, creq.size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, mreq.offset);
    for (uint32_t i = 0; i < creq.size / 4; i++) map[i] = 0xffff0000;
    if (drmModeSetCrtc(fd, crtc, fb, 0, 0, &conn->connector_id, 1, &conn->modes[0])) { perror("setcrtc"); return 1; }
    printf("setcrtc ok, cycling colours\n"); fflush(stdout);
    uint32_t cols[3] = { 0xffff0000, 0xff00ff00, 0xff0000ff };
    for (int n = 0; n < 15; n++) {
        for (uint32_t i = 0; i < creq.size / 4; i++) map[i] = cols[n % 3];
        usleep(1000000);
    }
    return 0;
}
