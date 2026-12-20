// SDL 3D demo: rotating shaded cube rendered with SDL's software renderer.
// On the phone build (HAVE_KMS) the SDL window surface is presented on the
// display through the legacy KMS API so it can run as a plain root binary.
#define SDL_MAIN_HANDLED
#include <SDL.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef HAVE_KMS
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <drm/drm.h>
#include <drm/drm_mode.h>

static struct {
    int fd;
    uint32_t fb;
    uint64_t size;
    uint32_t pitch;
    void *map;
} kms;

static int kms_setup(unsigned w, unsigned h)
{
    kms.fd = open("/dev/dri/card0", O_RDWR | O_CLOEXEC);
    if (kms.fd < 0) { perror("open card0"); return -1; }
    ioctl(kms.fd, DRM_IOCTL_SET_MASTER, 0);

    struct drm_mode_card_res res = { 0 };
    if (ioctl(kms.fd, DRM_IOCTL_MODE_GETRESOURCES, &res)) { perror("getresources"); return -1; }
    uint32_t conns[16], crtcs[16], encs[16];
    res.connector_id_ptr = (uint64_t)(uintptr_t)conns;
    res.crtc_id_ptr = (uint64_t)(uintptr_t)crtcs;
    res.encoder_id_ptr = (uint64_t)(uintptr_t)encs;
    res.count_connectors = res.count_connectors > 16 ? 16 : res.count_connectors;
    res.count_crtcs = res.count_crtcs > 16 ? 16 : res.count_crtcs;
    res.count_encoders = res.count_encoders > 16 ? 16 : res.count_encoders;
    if (ioctl(kms.fd, DRM_IOCTL_MODE_GETRESOURCES, &res)) { perror("getresources2"); return -1; }

    uint32_t conn_id = 0, crtc_id = res.count_crtcs ? crtcs[0] : 0;
    struct drm_mode_modeinfo mode;
    memset(&mode, 0, sizeof mode);
    fprintf(stderr, "KMS: %u connectors %u crtcs %u encoders\n",
            res.count_connectors, res.count_crtcs, res.count_encoders);
    for (uint32_t i = 0; i < res.count_connectors; i++) {
        struct drm_mode_get_connector c = { .connector_id = conns[i] };
        if (ioctl(kms.fd, DRM_IOCTL_MODE_GETCONNECTOR, &c)) { perror("getconnector"); continue; }
        fprintf(stderr, "KMS: connector %u connection %u modes %u encoders %u\n",
                conns[i], c.connection, c.count_modes, c.count_encoders);
        if (c.connection != 1 || c.count_modes == 0) continue;
        struct drm_mode_modeinfo modes[16];
        uint32_t enc_ids[8];
        uint32_t props[32], prop_vals[32];
        c.modes_ptr = (uint64_t)(uintptr_t)modes;
        c.encoders_ptr = (uint64_t)(uintptr_t)enc_ids;
        c.props_ptr = (uint64_t)(uintptr_t)props;
        c.prop_values_ptr = (uint64_t)(uintptr_t)prop_vals;
        c.count_props = c.count_props > 32 ? 32 : c.count_props;
        c.count_modes = c.count_modes > 16 ? 16 : c.count_modes;
        c.count_encoders = c.count_encoders > 8 ? 8 : c.count_encoders;
        if (ioctl(kms.fd, DRM_IOCTL_MODE_GETCONNECTOR, &c)) { perror("getconnector2"); continue; }
        fprintf(stderr, "KMS: mode0 '%s' %ux%u clock %u\n", modes[0].name, modes[0].hdisplay, modes[0].vdisplay, modes[0].clock);
        if (conn_id && conns[i] != 111) continue;
        conn_id = conns[i];
        mode = modes[0];
        if (c.encoder_id) {
            struct drm_mode_get_encoder e = { .encoder_id = c.encoder_id };
            if (!ioctl(kms.fd, DRM_IOCTL_MODE_GETENCODER, &e) && e.crtc_id)
                crtc_id = e.crtc_id;
        }
        if (conn_id == 111) break;
    }
    if (!conn_id) { fprintf(stderr, "no connected connector\n"); return -1; }

    struct drm_mode_create_dumb cd = { .width = w, .height = h, .bpp = 32 };
    if (ioctl(kms.fd, DRM_IOCTL_MODE_CREATE_DUMB, &cd)) { perror("create dumb"); return -1; }
    struct drm_mode_fb_cmd fc = { .width = w, .height = h, .bpp = 32, .depth = 24,
                                 .pitch = cd.pitch, .handle = cd.handle };
    if (ioctl(kms.fd, DRM_IOCTL_MODE_ADDFB, &fc)) { perror("addfb"); return -1; }
    struct drm_mode_map_dumb md = { .handle = cd.handle };
    if (ioctl(kms.fd, DRM_IOCTL_MODE_MAP_DUMB, &md)) { perror("map dumb"); return -1; }
#ifdef __ANDROID__
    /* 32-bit off_t would truncate DRM dumb-buffer offsets above 4 GiB. */
    kms.map = mmap64(NULL, cd.size, PROT_READ | PROT_WRITE, MAP_SHARED, kms.fd,
                     (off64_t)md.offset);
#else
    kms.map = mmap(NULL, cd.size, PROT_READ | PROT_WRITE, MAP_SHARED, kms.fd, md.offset);
#endif
    if (kms.map == MAP_FAILED) { perror("mmap"); return -1; }
    kms.size = cd.size;
    kms.pitch = cd.pitch;
    kms.fb = fc.fb_id;

    struct drm_mode_crtc c = { .crtc_id = crtc_id, .fb_id = fc.fb_id,
                               .set_connectors_ptr = (uint64_t)(uintptr_t)&conn_id,
                               .count_connectors = 1, .mode = mode, .mode_valid = 1 };
    if (ioctl(kms.fd, DRM_IOCTL_MODE_SETCRTC, &c)) { perror("setcrtc"); return -1; }
    fprintf(stderr, "KMS: connector %u crtc %u fb %u %ux%u pitch %u\n",
            conn_id, crtc_id, fc.fb_id, w, h, cd.pitch);
    return 0;
}

static void kms_present(SDL_Surface *surf)
{
    if (!kms.map) return;
    uint32_t rows = (uint32_t)surf->h;
    uint32_t bytes = (uint32_t)surf->w * 4u;
    if (bytes > kms.pitch) bytes = kms.pitch;
    for (uint32_t y = 0; y < rows && (uint64_t)y * kms.pitch < kms.size; y++) {
        memcpy((uint8_t *)kms.map + (uint64_t)y * kms.pitch,
               (uint8_t *)surf->pixels + (uint64_t)y * surf->pitch,
               bytes);
    }
}
#endif

typedef struct { float x, y, z; } vec3;

static const vec3 cube_verts[8] = {
    { -1, -1, -1 }, { 1, -1, -1 }, { 1, 1, -1 }, { -1, 1, -1 },
    { -1, -1, 1 },  { 1, -1, 1 },  { 1, 1, 1 },  { -1, 1, 1 },
};
static const int faces[6][4] = {
    { 0, 1, 2, 3 }, { 5, 4, 7, 6 }, { 4, 0, 3, 7 },
    { 1, 5, 6, 2 }, { 3, 2, 6, 7 }, { 4, 5, 1, 0 },
};
static const SDL_Color face_colors[6] = {
    { 220, 70, 70, 255 }, { 70, 220, 70, 255 }, { 70, 70, 220, 255 },
    { 220, 220, 70, 255 }, { 220, 70, 220, 255 }, { 70, 220, 220, 255 },
};

struct projected {
    SDL_FPoint p[4];
    float depth;
    int face;
};

static vec3 rotate(vec3 v, float ax, float ay)
{
    float cy = cosf(ay), sy = sinf(ay), cx = cosf(ax), sx = sinf(ax);
    vec3 r;
    r.x = v.x * cy + v.z * sy;
    r.z = -v.x * sy + v.z * cy;
    r.y = v.y * cx - r.z * sx;
    r.z = v.y * sx + r.z * cx;
    return r;
}

static int cmp_depth(const void *a, const void *b)
{
    const struct projected *pa = a, *pb = b;
    return (pa->depth < pb->depth) - (pa->depth > pb->depth);
}

int main(int argc, char **argv)
{
    (void)argc;
    (void)argv;
    SDL_SetMainReady();
    if (SDL_Init(SDL_INIT_VIDEO | SDL_INIT_EVENTS) != 0) {
        fprintf(stderr, "SDL_Init: %s\n", SDL_GetError());
        return 1;
    }
    const int W = 720, H = 1600;
    SDL_Window *win = SDL_CreateWindow("SDL 3D cube", SDL_WINDOWPOS_UNDEFINED,
                                      SDL_WINDOWPOS_UNDEFINED, W, H, 0);
    if (!win) { fprintf(stderr, "CreateWindow: %s\n", SDL_GetError()); return 1; }
    SDL_Surface *surf = SDL_GetWindowSurface(win);
    if (!surf) { fprintf(stderr, "GetWindowSurface: %s\n", SDL_GetError()); return 1; }
    SDL_Renderer *ren = SDL_CreateSoftwareRenderer(surf);
    if (!ren) { fprintf(stderr, "SoftwareRenderer: %s\n", SDL_GetError()); return 1; }

#ifdef HAVE_KMS
    int use_kms = getenv("SDL_KMS") != NULL;
    if (use_kms && kms_setup((unsigned)surf->w, (unsigned)surf->h)) return 1;
#endif

    printf("video driver: %s, surface %dx%d format %s\n",
           SDL_GetCurrentVideoDriver(), surf->w, surf->h,
           SDL_GetPixelFormatName(surf->format->format));
    fflush(stdout);

    int running = 1;
    int frames = 0;
    float angle = 0.0f;
    const char *snap = getenv("SDL_SNAP");
    while (running) {
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            if (ev.type == SDL_QUIT ||
                (ev.type == SDL_KEYDOWN && ev.key.keysym.sym == SDLK_ESCAPE))
                running = 0;
        }
        SDL_SetRenderDrawColor(ren, 12, 12, 28, 255);
        SDL_RenderClear(ren);

        float ax = 0.45f + angle * 0.35f, ay = angle;
        struct projected proj[6];
        for (int f = 0; f < 6; f++) {
            float depth = 0;
            for (int k = 0; k < 4; k++) {
                vec3 v = rotate(cube_verts[faces[f][k]], ax, ay);
                float d = 4.5f - v.z;
                if (d < 0.5f) d = 0.5f;
                float s = (H * 0.5f) / d;
                proj[f].p[k].x = W * 0.5f + v.x * s;
                proj[f].p[k].y = H * 0.5f - v.y * s;
                depth += d;
            }
            proj[f].depth = depth * 0.25f;
            proj[f].face = f;
        }
        qsort(proj, 6, sizeof(proj[0]), cmp_depth);
        for (int i = 0; i < 6; i++) {
            int f = proj[i].face;
            float shade = 0.55f + 0.45f * (1.0f - (proj[i].depth - 3.5f));
            if (shade < 0.35f) shade = 0.35f;
            if (shade > 1.0f) shade = 1.0f;
            SDL_Color col = face_colors[f];
            SDL_Vertex v[4];
            for (int k = 0; k < 4; k++) {
                v[k].position = proj[i].p[k];
                v[k].color = (SDL_Color){ (Uint8)(col.r * shade),
                                         (Uint8)(col.g * shade),
                                         (Uint8)(col.b * shade), 255 };
                v[k].tex_coord = (SDL_FPoint){ 0, 0 };
            }
            int idx[6] = { 0, 1, 2, 0, 2, 3 };
            SDL_RenderGeometry(ren, NULL, v, 4, idx, 6);
        }
        SDL_RenderPresent(ren);
#ifdef HAVE_KMS
        if (use_kms) kms_present(surf);
#endif
        angle += 0.02f;
        frames++;
        if (snap && frames == 40) {
            SDL_SaveBMP(surf, snap);
            running = 0;
        }
        SDL_Delay(16);
    }
    SDL_DestroyRenderer(ren);
    SDL_DestroyWindow(win);
    SDL_Quit();
    return 0;
}
