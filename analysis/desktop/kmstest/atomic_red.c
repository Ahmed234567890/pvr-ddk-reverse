// Minimal atomic KMS test: set the DSI connector mode and scan out a solid red plane.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

static uint32_t find_prop(int fd, uint32_t obj, uint32_t type, const char *name)
{
    drmModeObjectProperties *props = drmModeObjectGetProperties(fd, obj, type);
    if (!props) return 0;
    uint32_t id = 0;
    for (uint32_t i = 0; i < props->count_props; i++) {
        drmModePropertyRes *p = drmModeGetProperty(fd, props->props[i]);
        if (p && !strcmp(p->name, name)) { id = p->prop_id; drmModeFreeProperty(p); break; }
        if (p) drmModeFreeProperty(p);
    }
    drmModeFreeObjectProperties(props);
    return id;
}

int main(void)
{
    int fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { perror("open"); return 1; }
    if (drmSetMaster(fd)) perror("setmaster");
    drmSetClientCap(fd, DRM_CLIENT_CAP_ATOMIC, 1);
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
    printf("connector %u mode %ux%u crtc %u\n", conn->connector_id, w, h, crtc);

    struct drm_mode_create_dumb creq = { .width = w, .height = h, .bpp = 32 };
    if (drmIoctl(fd, DRM_IOCTL_MODE_CREATE_DUMB, &creq)) { perror("dumb"); return 1; }
    uint32_t fb;
    if (drmModeAddFB(fd, w, h, 24, 32, creq.pitch, creq.handle, &fb)) { perror("addfb"); return 1; }
    struct drm_mode_map_dumb mreq = { .handle = creq.handle };
    drmIoctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &mreq);
    uint32_t *map = mmap(NULL, creq.size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, mreq.offset);
    for (uint32_t i = 0; i < creq.size / 4; i++) map[i] = 0x00ff0000;

    uint32_t plane = 0;
    drmModePlaneRes *pres = drmModeGetPlaneResources(fd);
    for (uint32_t i = 0; i < pres->count_planes && !plane; i++) {
        drmModePlane *pl = drmModeGetPlane(fd, pres->planes[i]);
        if (pl && (pl->possible_crtcs & (1u << 0))) plane = pl->plane_id;
        if (pl) drmModeFreePlane(pl);
    }
    printf("plane %u\n", plane);

    uint32_t mode_blob;
    drmModeCreatePropertyBlob(fd, &conn->modes[0], sizeof(conn->modes[0]), &mode_blob);
    drmModeAtomicReq *req = drmModeAtomicAlloc();
    drmModeAtomicAddProperty(req, conn->connector_id, find_prop(fd, conn->connector_id, DRM_MODE_OBJECT_CONNECTOR, "CRTC_ID"), crtc);
    drmModeAtomicAddProperty(req, crtc, find_prop(fd, crtc, DRM_MODE_OBJECT_CRTC, "MODE_ID"), mode_blob);
    drmModeAtomicAddProperty(req, crtc, find_prop(fd, crtc, DRM_MODE_OBJECT_CRTC, "ACTIVE"), 1);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "FB_ID"), fb);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "CRTC_ID"), crtc);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "SRC_X"), 0);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "SRC_Y"), 0);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "SRC_W"), w << 16);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "SRC_H"), h << 16);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "CRTC_X"), 0);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "CRTC_Y"), 0);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "CRTC_W"), w);
    drmModeAtomicAddProperty(req, plane, find_prop(fd, plane, DRM_MODE_OBJECT_PLANE, "CRTC_H"), h);
    int ret = drmModeAtomicCommit(fd, req, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
    printf("atomic commit -> %d (%s)\n", ret, ret ? strerror(errno) : "ok");
    fflush(stdout);
    sleep(30);
    return 0;
}
