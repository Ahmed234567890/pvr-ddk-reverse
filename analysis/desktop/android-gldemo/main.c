// Native GLES2 benchmark for Android on the GE8322: spinning lit cube with an
// on-screen FPS counter drawn as seven-segment digits, FPS also in logcat.
#include <android_native_app_glue.h>
#include <android/log.h>
#include <EGL/egl.h>
#include <GLES2/gl2.h>
#include <math.h>
#include <stdio.h>
#include <string.h>
#include <time.h>

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "gldemo", __VA_ARGS__)

struct engine {
    struct android_app *app;
    EGLDisplay display;
    EGLSurface surface;
    EGLContext context;
    int width, height;
    GLuint cube_prog, seg_prog, cube_vbo, seg_vbo;
    GLint u_mvp, u_nrm;
    GLint seg_a_pos;
    float angle;
    int frames;
    double last_time;
    int fps;
};

static const char *cube_vs =
    "attribute vec3 a_pos;\n"
    "attribute vec3 a_nrm;\n"
    "uniform mat4 u_mvp;\n"
    "uniform mat3 u_nrm;\n"
    "varying vec3 v_n;\n"
    "void main() {\n"
    "  gl_Position = u_mvp * vec4(a_pos, 1.0);\n"
    "  v_n = u_nrm * a_nrm;\n"
    "}\n";

static const char *cube_fs =
    "precision mediump float;\n"
    "varying vec3 v_n;\n"
    "void main() {\n"
    "  vec3 l = normalize(vec3(1.0, 2.0, 1.5));\n"
    "  float d = max(dot(normalize(v_n), l), 0.0);\n"
    "  vec3 base = vec3(1.0, 0.55, 0.2);\n"
    "  float acc = 0.0;\n"
    "  for (int i = 0; i < 8; i++) acc += sin(float(i) + v_n.x * 8.0) * 0.001;\n"
    "  gl_FragColor = vec4(base * (0.15 + 0.85 * d) + acc, 1.0);\n"
    "}\n";

static const char *seg_vs =
    "attribute vec2 a_pos;\n"
    "void main() { gl_Position = vec4(a_pos, 0.0, 1.0); }\n";

static const char *seg_fs =
    "precision mediump float;\n"
    "void main() { gl_FragColor = vec4(0.1, 1.0, 0.2, 1.0); }\n";

static GLuint compile(GLenum type, const char *src)
{
    GLuint s = glCreateShader(type);
    glShaderSource(s, 1, &src, NULL);
    glCompileShader(s);
    GLint ok = 0;
    glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) {
        char log[512];
        glGetShaderInfoLog(s, sizeof log, NULL, log);
        LOGI("shader error: %s", log);
    }
    return s;
}

static GLuint program(const char *vs, const char *fs)
{
    GLuint p = glCreateProgram();
    glAttachShader(p, compile(GL_VERTEX_SHADER, vs));
    glAttachShader(p, compile(GL_FRAGMENT_SHADER, fs));
    glLinkProgram(p);
    GLint ok = 0;
    glGetProgramiv(p, GL_LINK_STATUS, &ok);
    if (!ok) {
        char log[512];
        glGetProgramInfoLog(p, sizeof log, NULL, log);
        LOGI("link error: %s", log);
    }
    return p;
}

/* column-major 4x4 helpers */
static void mat_mul(float *out, const float *a, const float *b)
{
    float t[16];
    for (int c = 0; c < 4; c++)
        for (int r = 0; r < 4; r++) {
            float s = 0;
            for (int k = 0; k < 4; k++) s += a[k * 4 + r] * b[c * 4 + k];
            t[c * 4 + r] = s;
        }
    memcpy(out, t, sizeof t);
}

static void perspective(float *m, float aspect, float fovy, float zn, float zf)
{
    float f = 1.0f / tanf(fovy * 0.5f);
    memset(m, 0, 16 * sizeof(float));
    m[0] = f / aspect;
    m[5] = f;
    m[10] = (zf + zn) / (zn - zf);
    m[11] = -1.0f;
    m[14] = 2.0f * zf * zn / (zn - zf);
}

/* The vendor libm has no sincosf/sincos; the volatile barrier stops the
 * compiler from fusing a sin/cos pair into those symbols. */
static float safe_sinf(float x) { volatile float v = x; return sinf(v); }
static float safe_cosf(float x) { volatile float v = x; return cosf(v); }

static void rotate_xy(float *m, float ax, float ay)
{
    float cx = safe_cosf(ax), sx = safe_sinf(ax);
    float cy = safe_cosf(ay), sy = safe_sinf(ay);
    float rx[16] = { 1, 0, 0, 0, 0, cx, sx, 0, 0, -sx, cx, 0, 0, 0, 0, 1 };
    float ry[16] = { cy, 0, -sy, 0, 0, 1, 0, 0, sy, 0, cy, 0, 0, 0, 0, 1 };
    mat_mul(m, rx, ry);
}

static void translate_z(float *m, float z)
{
    m[14] += z;
}

/* cube: 36 vertices, position + normal */
static const float cube_data[] = {
    /* front */ -1,-1,1, 0,0,1,   1,-1,1, 0,0,1,   1,1,1, 0,0,1,
                1,1,1, 0,0,1,   -1,1,1, 0,0,1,   -1,-1,1, 0,0,1,
    /* back */  -1,-1,-1, 0,0,-1,  -1,1,-1, 0,0,-1,  1,1,-1, 0,0,-1,
                1,1,-1, 0,0,-1,  1,-1,-1, 0,0,-1,  -1,-1,-1, 0,0,-1,
    /* left */  -1,-1,-1, -1,0,0, -1,-1,1, -1,0,0,  -1,1,1, -1,0,0,
                -1,1,1, -1,0,0,  -1,1,-1, -1,0,0,  -1,-1,-1, -1,0,0,
    /* right */ 1,-1,-1, 1,0,0,  1,1,-1, 1,0,0,   1,1,1, 1,0,0,
                1,1,1, 1,0,0,   1,-1,1, 1,0,0,   1,-1,-1, 1,0,0,
    /* top */   -1,1,-1, 0,1,0,  1,1,-1, 0,1,0,   1,1,1, 0,1,0,
                1,1,1, 0,1,0,   -1,1,1, 0,1,0,   -1,1,-1, 0,1,0,
    /* bottom */-1,-1,-1, 0,-1,0, -1,-1,1, 0,-1,0, 1,-1,1, 0,-1,0,
                1,-1,1, 0,-1,0,  1,-1,-1, 0,-1,0, -1,-1,-1, 0,-1,0,
};

/* seven-segment layout: segments a..g */
static const int seg_map[10] = {
    0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07, 0x7f, 0x6f,
};

static int engine_init_display(struct engine *e)
{
    const EGLint attribs[] = {
        EGL_SURFACE_TYPE, EGL_WINDOW_BIT,
        EGL_BLUE_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_RED_SIZE, 8,
        EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT,
        EGL_NONE,
    };
    EGLint w, h, num_configs;
    EGLConfig config;
    e->display = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    eglInitialize(e->display, 0, 0);
    if (eglChooseConfig(e->display, attribs, &config, 1, &num_configs) != EGL_TRUE || num_configs < 1)
        return -1;
    EGLint format;
    eglGetConfigAttrib(e->display, config, EGL_NATIVE_VISUAL_ID, &format);
    ANativeWindow_setBuffersGeometry(e->app->window, 0, 0, format);
    e->surface = eglCreateWindowSurface(e->display, config, e->app->window, NULL);
    if (e->surface == EGL_NO_SURFACE) return -1;
    const EGLint ctxattr[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    e->context = eglCreateContext(e->display, config, EGL_NO_CONTEXT, ctxattr);
    if (eglMakeCurrent(e->display, e->surface, e->surface, e->context) != EGL_TRUE) return -1;
    eglQuerySurface(e->display, e->surface, EGL_WIDTH, &w);
    eglQuerySurface(e->display, e->surface, EGL_HEIGHT, &h);
    e->width = w;
    e->height = h;
    LOGI("GLES: %s | %s | %dx%d", glGetString(GL_VENDOR), glGetString(GL_RENDERER), w, h);

    e->cube_prog = program(cube_vs, cube_fs);
    e->u_mvp = glGetUniformLocation(e->cube_prog, "u_mvp");
    e->u_nrm = glGetUniformLocation(e->cube_prog, "u_nrm");
    glGenBuffers(1, &e->cube_vbo);
    glBindBuffer(GL_ARRAY_BUFFER, e->cube_vbo);
    glBufferData(GL_ARRAY_BUFFER, sizeof(cube_data), cube_data, GL_STATIC_DRAW);

    e->seg_prog = program(seg_vs, seg_fs);
    e->seg_a_pos = glGetAttribLocation(e->seg_prog, "a_pos");
    glGenBuffers(1, &e->seg_vbo);

    glViewport(0, 0, w, h);
    glEnable(GL_DEPTH_TEST);
    e->last_time = (double)clock() / CLOCKS_PER_SEC;
    return 0;
}

static void engine_term_display(struct engine *e)
{
    if (e->display != EGL_NO_DISPLAY) {
        eglMakeCurrent(e->display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
        if (e->context != EGL_NO_CONTEXT) eglDestroyContext(e->display, e->context);
        if (e->surface != EGL_NO_SURFACE) eglDestroySurface(e->display, e->surface);
        eglTerminate(e->display);
    }
    e->display = EGL_NO_DISPLAY;
    e->context = EGL_NO_CONTEXT;
    e->surface = EGL_NO_SURFACE;
}

static void draw_rect(struct engine *e, float x, float y, float w, float h)
{
    float v[12] = { x, y, x + w, y, x + w, y + h, x, y, x + w, y + h, x, y + h };
    glBindBuffer(GL_ARRAY_BUFFER, e->seg_vbo);
    glBufferData(GL_ARRAY_BUFFER, sizeof v, v, GL_STREAM_DRAW);
    glEnableVertexAttribArray(e->seg_a_pos);
    glVertexAttribPointer(e->seg_a_pos, 2, GL_FLOAT, GL_FALSE, 0, 0);
    glDrawArrays(GL_TRIANGLES, 0, 6);
}

/* one 7-segment digit in NDC, size s (height), origin x,y (bottom-left) */
static void draw_digit(struct engine *e, int d, float x, float y, float s)
{
    static const float hseg[7][4] = {
        { 0.1, 0.9, 0.7, 0.1 },  /* a top */
        { 0.8, 0.5, 0.1, 0.4 },  /* b top right */
        { 0.8, 0.0, 0.1, 0.4 },  /* c bottom right */
        { 0.1, 0.0, 0.7, 0.1 },  /* d bottom */
        { 0.0, 0.0, 0.1, 0.4 },  /* e bottom left */
        { 0.0, 0.5, 0.1, 0.4 },  /* f top left */
        { 0.1, 0.45, 0.7, 0.1 }, /* g middle */
    };
    int mask = seg_map[d];
    for (int i = 0; i < 7; i++) {
        if (!(mask & (1 << i))) continue;
        draw_rect(e, x + hseg[i][0] * s, y + hseg[i][1] * s,
                  hseg[i][2] * s, hseg[i][3] * s);
    }
}

static void engine_draw_frame(struct engine *e)
{
    if (e->display == NULL) return;
    float aspect = (float)e->width / (float)e->height;
    float proj[16], rot[16], mvp[16];
    perspective(proj, aspect, 1.0f, 0.1f, 100.0f);
    rotate_xy(rot, e->angle * 0.7f, e->angle);
    translate_z(rot, -8.0f);
    mat_mul(mvp, proj, rot);
    float nrm[9] = { rot[0], rot[1], rot[2], rot[4], rot[5], rot[6], rot[8], rot[9], rot[10] };

    glClearColor(0.03f, 0.04f, 0.08f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

    glUseProgram(e->cube_prog);
    glUniformMatrix4fv(e->u_mvp, 1, GL_FALSE, mvp);
    glUniformMatrix3fv(e->u_nrm, 1, GL_FALSE, nrm);
    glBindBuffer(GL_ARRAY_BUFFER, e->cube_vbo);
    GLint a_pos = glGetAttribLocation(e->cube_prog, "a_pos");
    GLint a_nrm = glGetAttribLocation(e->cube_prog, "a_nrm");
    glEnableVertexAttribArray(a_pos);
    glVertexAttribPointer(a_pos, 3, GL_FLOAT, GL_FALSE, 24, 0);
    glEnableVertexAttribArray(a_nrm);
    glVertexAttribPointer(a_nrm, 3, GL_FLOAT, GL_FALSE, 24, (void *)12);
    glDrawArrays(GL_TRIANGLES, 0, 36);
    glDisable(GL_DEPTH_TEST);

    /* FPS digits, top-left */
    char text[8];
    snprintf(text, sizeof text, "%d", e->fps);
    glUseProgram(e->seg_prog);
    float s = 0.14f, x = -0.9f, y = 0.7f;
    for (char *p = text; *p; p++) {
        draw_digit(e, *p - '0', x, y, s);
        x += s * 0.8f;
    }

    eglSwapBuffers(e->display, e->surface);
    glEnable(GL_DEPTH_TEST);

    e->frames++;
    e->angle += 0.02f;
    double now = (double)clock() / CLOCKS_PER_SEC;
    if (now - e->last_time >= 1.0) {
        e->fps = (int)(e->frames / (now - e->last_time));
        e->frames = 0;
        e->last_time = now;
        LOGI("FPS %d", e->fps);
    }
}

static void handle_cmd(struct android_app *app, int32_t cmd)
{
    struct engine *e = (struct engine *)app->userData;
    switch (cmd) {
    case APP_CMD_INIT_WINDOW:
        if (app->window) engine_init_display(e);
        break;
    case APP_CMD_TERM_WINDOW:
        engine_term_display(e);
        break;
    }
}

void android_main(struct android_app *state)
{
    struct engine e;
    memset(&e, 0, sizeof e);
    e.app = state;
    state->userData = &e;
    state->onAppCmd = handle_cmd;

    for (;;) {
        int events;
        struct android_poll_source *source;
        while (ALooper_pollOnce(e.display ? 0 : -1, NULL, &events, (void **)&source) >= 0) {
            if (source) source->process(state, source);
            if (state->destroyRequested) {
                engine_term_display(&e);
                return;
            }
        }
        if (e.display) engine_draw_frame(&e);
    }
}
