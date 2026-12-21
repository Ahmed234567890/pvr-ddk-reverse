// Native viewer: shows the Debian chroot framebuffer written to the app's
// external files dir, uploaded as a GLES texture and drawn full-screen.
#include <android_native_app_glue.h>
#include <android/log.h>
#include <EGL/egl.h>
#include <GLES2/gl2.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "dview", __VA_ARGS__)

#define MAGIC 0x47455331u
#define MAX_W 720
#define MAX_H 1600

struct engine {
    struct android_app *app;
    EGLDisplay display;
    EGLSurface surface;
    EGLContext context;
    GLuint prog, tex;
    GLint u_tex;
    uint32_t last_seq;
    char path[512];
    uint8_t *frame;
};

static uint8_t g_frame[16 + MAX_W * MAX_H * 4];

static const char *vs =
    "attribute vec2 a_pos;\n"
    "varying vec2 v_uv;\n"
    "void main() { gl_Position = vec4(a_pos, 0.0, 1.0); v_uv = a_pos * 0.5 + 0.5; }\n";

static const char *fs =
    "precision mediump float;\n"
    "varying vec2 v_uv;\n"
    "uniform sampler2D u_tex;\n"
    "void main() {\n"
    "  vec4 t = texture2D(u_tex, vec2(v_uv.x, 1.0 - v_uv.y));\n"
    "  gl_FragColor = vec4(t.b, t.g, t.r, 1.0);\n"
    "}\n";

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
        LOGI("shader: %s", log);
    }
    return s;
}

static int init_display(struct engine *e)
{
    const EGLint attribs[] = { EGL_SURFACE_TYPE, EGL_WINDOW_BIT,
                              EGL_BLUE_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_RED_SIZE, 8,
                              EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT, EGL_NONE };
    EGLint w, h, num;
    EGLConfig config;
    e->display = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    eglInitialize(e->display, 0, 0);
    if (eglChooseConfig(e->display, attribs, &config, 1, &num) != EGL_TRUE || num < 1)
        return -1;
    EGLint format;
    eglGetConfigAttrib(e->display, config, EGL_NATIVE_VISUAL_ID, &format);
    ANativeWindow_setBuffersGeometry(e->app->window, 0, 0, format);
    e->surface = eglCreateWindowSurface(e->display, config, e->app->window, NULL);
    if (e->surface == EGL_NO_SURFACE) return -1;
    const EGLint ctxattr[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    e->context = eglCreateContext(e->display, config, EGL_NO_CONTEXT, ctxattr);
    if (eglMakeCurrent(e->display, e->surface, e->surface, e->context) != EGL_TRUE)
        return -1;
    eglQuerySurface(e->display, e->surface, EGL_WIDTH, &w);
    eglQuerySurface(e->display, e->surface, EGL_HEIGHT, &h);
    LOGI("GLES %s | %s | %dx%d", glGetString(GL_VENDOR), glGetString(GL_RENDERER), w, h);
    glViewport(0, 0, w, h);

    GLuint p = glCreateProgram();
    glAttachShader(p, compile(GL_VERTEX_SHADER, vs));
    glAttachShader(p, compile(GL_FRAGMENT_SHADER, fs));
    glBindAttribLocation(p, 0, "a_pos");
    glLinkProgram(p);
    e->prog = p;
    e->u_tex = glGetUniformLocation(p, "u_tex");
    glGenTextures(1, &e->tex);
    glBindTexture(GL_TEXTURE_2D, e->tex);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, MAX_W, MAX_H, 0, GL_RGBA, GL_UNSIGNED_BYTE, NULL);
    return 0;
}

static void term_display(struct engine *e)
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

static void update_texture(struct engine *e)
{
    uint32_t hdr[4];
    int fd = open(e->path, O_RDONLY);
    if (fd < 0) return;
    if (read(fd, hdr, sizeof hdr) == (ssize_t)sizeof hdr && hdr[0] == MAGIC &&
        hdr[1] != e->last_seq && hdr[2] <= MAX_W && hdr[3] <= MAX_H) {
        size_t want = (size_t)hdr[2] * hdr[3] * 4;
        ssize_t got = read(fd, e->frame, want);
        if (got == (ssize_t)want) {
            glBindTexture(GL_TEXTURE_2D, e->tex);
            glTexSubImage2D(GL_TEXTURE_2D, 0, 0, 0, hdr[2], hdr[3],
                            GL_RGBA, GL_UNSIGNED_BYTE, e->frame);
            e->last_seq = hdr[1];
        }
    }
    close(fd);
}

static void draw(struct engine *e)
{
    static const float quad[] = { -1, -1, 1, -1, 1, 1, -1, -1, 1, 1, -1, 1 };
    glClearColor(0, 0, 0, 1);
    glClear(GL_COLOR_BUFFER_BIT);
    glUseProgram(e->prog);
    glActiveTexture(GL_TEXTURE0);
    glBindTexture(GL_TEXTURE_2D, e->tex);
    glUniform1i(e->u_tex, 0);
    glEnableVertexAttribArray(0);
    glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 0, quad);
    glDrawArrays(GL_TRIANGLES, 0, 6);
    eglSwapBuffers(e->display, e->surface);
}

static void handle_cmd(struct android_app *app, int32_t cmd)
{
    struct engine *e = app->userData;
    if (cmd == APP_CMD_INIT_WINDOW && app->window)
        init_display(e);
    else if (cmd == APP_CMD_TERM_WINDOW)
        term_display(e);
}

void android_main(struct android_app *state)
{
    struct engine e;
    memset(&e, 0, sizeof e);
    e.app = state;
    e.frame = g_frame;
    snprintf(e.path, sizeof e.path, "/data/data/org.ge8322.desktop/files/frame.bin");
    state->userData = &e;
    state->onAppCmd = handle_cmd;

    for (;;) {
        int events;
        struct android_poll_source *source;
        while (ALooper_pollOnce(e.display ? 16 : -1, NULL, &events, (void **)&source) >= 0) {
            if (source) source->process(state, source);
            if (state->destroyRequested) {
                term_display(&e);
                return;
            }
        }
        if (e.display) {
            update_texture(&e);
            draw(&e);
        }
    }
}
