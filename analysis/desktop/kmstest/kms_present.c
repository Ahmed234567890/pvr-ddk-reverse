// Present an X server's root window on the phone KMS display using the
// legacy API (the same path kms-console uses).
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>

static int kms_setup(int *fd_out, uint32_t *fb_out, uint32_t *size_out,
                     uint32_t *pitch_out, void **map_out, uint32_t *w_out, uint32_t *h_out)
{
    int fd = open("/dev/dri/card0", O_RDWR | O_CLOEXEC);
    if (fd < 0) { perror("open card0"); return -1; }
    if (drmSetMaster(fd)) perror("setmaster");
    drmModeRes *res = drmModeGetResources(fd);
    if (!res) { perror("resources"); return -1; }
    drmModeConnector *conn = NULL;
    for (int i = 0; i < res->count_connectors; i++) {
        drmModeConnector *c = drmModeGetConnector(fd, res->connectors[i]);
        if (!c) continue;
        if (c->connector_id == 111 && c->connection == DRM_MODE_CONNECTED) { conn = c; break; }
        if (!conn && c->connection == DRM_MODE_CONNECTED && c->count_modes > 0) conn = c;
        else drmModeFreeConnector(c);
    }
    if (!conn) { fprintf(stderr, "no connector\n"); return -1; }
    uint32_t crtc = res->crtcs[0];
    drmModeEncoder *enc = conn->encoder_id ? drmModeGetEncoder(fd, conn->encoder_id) : NULL;
    if (enc && enc->crtc_id) crtc = enc->crtc_id;
    if (enc) drmModeFreeEncoder(enc);
    struct drm_mode_create_dumb creq = { .width = conn->modes[0].hdisplay,
                                        .height = conn->modes[0].vdisplay, .bpp = 32 };
    if (drmIoctl(fd, DRM_IOCTL_MODE_CREATE_DUMB, &creq)) { perror("dumb"); return -1; }
    if (drmModeAddFB(fd, creq.width, creq.height, 24, 32, creq.pitch, creq.handle, fb_out)) { perror("addfb"); return -1; }
    struct drm_mode_map_dumb mreq = { .handle = creq.handle };
    if (drmIoctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &mreq)) { perror("mapdumb"); return -1; }
    void *map = mmap(NULL, creq.size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, mreq.offset);
    if (map == MAP_FAILED) { perror("mmap"); return -1; }
    if (drmModeSetCrtc(fd, crtc, *fb_out, 0, 0, &conn->connector_id, 1, &conn->modes[0])) { perror("setcrtc"); return -1; }
    *fd_out = fd; *size_out = creq.size; *pitch_out = creq.pitch; *map_out = map;
    *w_out = creq.width; *h_out = creq.height;
    printf("KMS up: %ux%u pitch %u\n", creq.width, creq.height, creq.pitch);
    return 0;
}

int main(int argc, char **argv)
{
    const char *dpy_name = argc > 1 ? argv[1] : ":1";
    int fd; uint32_t fb, size, pitch, kw, kh; void *map;
    if (kms_setup(&fd, &fb, &size, &pitch, &map, &kw, &kh)) return 1;
    Display *dpy = XOpenDisplay(dpy_name);
    if (!dpy) { fprintf(stderr, "cannot open display %s\n", dpy_name); return 1; }
    int scr = DefaultScreen(dpy);
    Window root = RootWindow(dpy, scr);
    int w = DisplayWidth(dpy, scr), h = DisplayHeight(dpy, scr);
    printf("X %s: %dx%d\n", dpy_name, w, h);
    if (w > kw) w = kw;
    if (h > kh) h = kh;
    for (;;) {
        XImage *img = XGetImage(dpy, root, 0, 0, w, h, AllPlanes, ZPixmap);
        if (!img) { fprintf(stderr, "XGetImage failed\n"); break; }
        for (int y = 0; y < h; y++) {
            uint8_t *dst = (uint8_t *)map + (uint64_t)y * pitch;
            uint8_t *src = (uint8_t *)img->data + (uint64_t)y * img->bytes_per_line;
            memcpy(dst, src, (size_t)w * 4);
        }
        XDestroyImage(img);
        usleep(100000);
    }
    return 0;
}
