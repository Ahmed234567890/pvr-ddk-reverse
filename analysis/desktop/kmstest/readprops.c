// Read current DRM object property values for the CRTC's primary plane.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

static void dump(int fd, uint32_t id, uint32_t type, const char *tag)
{
    drmModeObjectProperties *props = drmModeObjectGetProperties(fd, id, type);
    if (!props) { printf("%s %u: no props\n", tag, id); return; }
    printf("%s %u:\n", tag, id);
    for (uint32_t i = 0; i < props->count_props; i++) {
        drmModePropertyRes *p = drmModeGetProperty(fd, props->props[i]);
        if (!p) continue;
        printf("  %-24s = %llu\n", p->name, (unsigned long long)props->prop_values[i]);
        drmModeFreeProperty(p);
    }
    drmModeFreeObjectProperties(props);
}

int main(void)
{
    int fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { perror("open"); return 1; }
    drmSetClientCap(fd, DRM_CLIENT_CAP_UNIVERSAL_PLANES, 1);
    drmSetClientCap(fd, DRM_CLIENT_CAP_ATOMIC, 1);
    drmModeRes *res = drmModeGetResources(fd);
    drmModePlaneRes *pres = drmModeGetPlaneResources(fd);
    for (uint32_t i = 0; i < pres->count_planes; i++) {
        drmModePlane *pl = drmModeGetPlane(fd, pres->planes[i]);
        if (!pl) continue;
        printf("plane %u crtc=%u possible_crtcs=0x%x\n", pl->plane_id, pl->crtc_id, pl->possible_crtcs);
        if (pl->crtc_id) dump(fd, pl->plane_id, DRM_MODE_OBJECT_PLANE, " plane");
        drmModeFreePlane(pl);
    }
    for (uint32_t i = 0; i < res->count_crtcs; i++) dump(fd, res->crtcs[i], DRM_MODE_OBJECT_CRTC, "crtc");
    for (uint32_t i = 0; i < res->count_connectors; i++) dump(fd, res->connectors[i], DRM_MODE_OBJECT_CONNECTOR, "conn");
    return 0;
}
