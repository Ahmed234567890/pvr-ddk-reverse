// LD_PRELOAD shim: drop DRM DIRTYFB ioctls (the console path never issues them).
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdarg.h>
#include <stdint.h>
#include <errno.h>

static int is_dirtyfb(unsigned long req)
{
    return ((req >> 8) & 0xff) == 0x64 && (req & 0xff) == 0xb2;
}

int drmIoctl(int fd, unsigned long request, void *arg)
{
    static int (*real)(int, unsigned long, void *);
    if (!real) real = dlsym(RTLD_NEXT, "drmIoctl");
    if (is_dirtyfb(request)) return 0;
    return real(fd, request, arg);
}

int ioctl(int fd, unsigned long request, ...)
{
    static int (*real)(int, unsigned long, ...);
    va_list ap;
    void *arg;
    if (!real) real = dlsym(RTLD_NEXT, "ioctl");
    va_start(ap, request);
    arg = va_arg(ap, void *);
    va_end(ap);
    if (is_dirtyfb(request)) return 0;
    return real(fd, request, arg);
}
