#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <xf86drm.h>
#include <xf86drmMode.h>

int main(int argc, char **argv)
{
    if (argc < 2) return 1;
    int fd = open("/dev/dri/card0", O_RDWR);
    drmModePropertyBlobPtr blob = drmModeGetPropertyBlob(fd, strtoul(argv[1], NULL, 0));
    if (!blob) { perror("blob"); return 1; }
    drmModeModeInfo m;
    memcpy(&m, blob->data, sizeof(m));
    printf("clock %u hdisp %u hs %u he %u ht %u hskew %u vdisp %u vs %u ve %u vt %u vscan %u vrefresh %u flags 0x%x type 0x%x name '%s'\n",
           m.clock, m.hdisplay, m.hsync_start, m.hsync_end, m.htotal, m.hskew,
           m.vdisplay, m.vsync_start, m.vsync_end, m.vtotal, m.vscan,
           m.vrefresh, m.flags, m.type, m.name);
    return 0;
}
