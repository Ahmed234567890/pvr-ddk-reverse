// Native GLES2 demo for Android on the GE8322: a rotating coloured triangle.
#include <android_native_app_glue.h>
#include <android/log.h>
#include <EGL/egl.h>
#include <GLES2/gl2.h>
#include <math.h>
#include <string.h>

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "gldemo", __VA_ARGS__)

struct engine {
    struct android_app *app;
    EGLDisplay display;
    EGLSurface surface;
    EGLContext context;
    int width, height;
    GLuint program;
    GLint u_angle;
    float angle;
};

static const char *vsrc =
    "attribute vec4 a_pos;\n"
    "uniform float u_angle;\n"
    "varying vec3 v_col;\n"
    "void main() {\n"
    "  float c = cos(u_angle), s = sin(u_angle);\n"
    "  mat2 r = mat2(c, s, -s, c);\n"
    "  gl_Position = vec4(r * a_pos.xy, a_pos.z, 1.0);\n"
    "  v_col = vec3(0.5 + 0.5 * a_pos.x, 0.5 + 0.5 * a_pos.y, 1.0);\n"
    "}\n";

static const char *fsrc =
    "precision mediump float;\n"
    "varying vec3 v_col;\n"
    "void main() { gl_FragColor = vec4(v_col, 1.0); }\n";

static const float verts[] = {
    0.0f, 0.8f, 0.0f,
    -0.8f, -0.6f, 0.0f,
    0.8f, -0.6f, 0.0f,
};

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
    if (eglChooseConfig(e->display, attribs, &config, 1, &num_configs) != EGL_TRUE ||
        num_configs < 1) {
        LOGI("eglChooseConfig failed");
        return -1;
    }
    EGLint format;
    eglGetConfigAttrib(e->display, config, EGL_NATIVE_VISUAL_ID, &format);
    ANativeWindow_setBuffersGeometry(e->app->window, 0, 0, format);
    e->surface = eglCreateWindowSurface(e->display, config, e->app->window, NULL);
    if (e->surface == EGL_NO_SURFACE) {
        LOGI("eglCreateWindowSurface failed 0x%x", eglGetError());
        return -1;
    }
    const EGLint ctxattr[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    e->context = eglCreateContext(e->display, config, EGL_NO_CONTEXT, ctxattr);
    if (eglMakeCurrent(e->display, e->surface, e->surface, e->context) != EGL_TRUE) {
        LOGI("eglMakeCurrent failed 0x%x", eglGetError());
        return -1;
    }
    eglQuerySurface(e->display, e->surface, EGL_WIDTH, &w);
    eglQuerySurface(e->display, e->surface, EGL_HEIGHT, &h);
    e->width = w;
    e->height = h;
    LOGI("GLES: %s | %s | surface %dx%d", glGetString(GL_VENDOR),
         glGetString(GL_RENDERER), w, h);

    GLuint vs = compile(GL_VERTEX_SHADER, vsrc);
    GLuint fs = compile(GL_FRAGMENT_SHADER, fsrc);
    e->program = glCreateProgram();
    glAttachShader(e->program, vs);
    glAttachShader(e->program, fs);
    glBindAttribLocation(e->program, 0, "a_pos");
    glLinkProgram(e->program);
    GLint ok = 0;
    glGetProgramiv(e->program, GL_LINK_STATUS, &ok);
    if (!ok) {
        char log[512];
        glGetProgramInfoLog(e->program, sizeof log, NULL, log);
        LOGI("link error: %s", log);
        return -1;
    }
    e->u_angle = glGetUniformLocation(e->program, "u_angle");
    glViewport(0, 0, w, h);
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

static void engine_draw_frame(struct engine *e)
{
    if (e->display == NULL) return;
    glClearColor(0.05f, 0.05f, 0.12f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);
    glUseProgram(e->program);
    glUniform1f(e->u_angle, e->angle);
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, verts);
    glEnableVertexAttribArray(0);
    glDrawArrays(GL_TRIANGLES, 0, 3);
    eglSwapBuffers(e->display, e->surface);
    e->angle += 0.04f;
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
        while (ALooper_pollOnce(e.display ? 16 : -1, NULL, &events,
                               (void **)&source) >= 0) {
            if (source) source->process(state, source);
            if (state->destroyRequested) {
                engine_term_display(&e);
                return;
            }
        }
        if (e.display) engine_draw_frame(&e);
    }
}
