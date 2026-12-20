# Native GLES 3D window on Android (our own code, GPU rendered)

First working "our own 3D program as a window on top of SurfaceFlinger".

- `main.c`: `android.app.NativeActivity` (no Java code, `android:hasCode="false"`)
  rendering a rotating gradient triangle with GLES2 through EGL on the
  ANativeWindow. Logs `GLES: Imagination Technologies | PowerVR Rogue GE8322 |
  surface 720x1600`.
- `AndroidManifest.xml`: native activity, `android.app.lib_name = gldemo`.
- `gldemo-window.png`: `adb exec-out screencap` of the running window.

Build (NDK r26d, on the host):

    $NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/armv7a-linux-androideabi21-clang \
      -shared -fPIC -O2 -o libgldemo.so main.c \
      $NDK/sources/android/native_app_glue/android_native_app_glue.c \
      -I$NDK/sources/android/native_app_glue \
      -landroid -lEGL -lGLESv2 -llog -u ANativeActivity_onCreate

Package with build-tools r34 and the phone's own framework resources instead
of android.jar:

    aapt2 link -o base.apk -I framework-res.apk --manifest AndroidManifest.xml \
        --min-sdk-version 21 --target-sdk-version 30
    zip base.apk lib/armeabi-v7a/libgldemo.so
    zipalign -f 4 base.apk aligned.apk
    apksigner sign --ks debug.keystore ... --out gldemo.apk aligned.apk
    adb install -r gldemo.apk
    adb shell am start -n org.ge8322.gldemo/android.app.NativeActivity

This is the vendor PowerVR GLES driver doing the rasterisation on the GPU,
with SurfaceFlinger compositing the window.

## FPS benchmark

`main.c` now renders a spinning lit cube with a small per-pixel load loop and
draws the measured FPS as seven-segment digits (green, top-left) using the GPU,
logging `FPS <n>` to logcat once per second. Measured on the phone:
`GLES: Imagination Technologies | PowerVR Rogue GE8322 | 720x1600`,
`FPS 290` (uncapped, swap interval not forced to vsync).
Screenshot: `gldemo-fps-290.png`.

glmark2 and vkmark are not usable here directly: glmark2's Android port is
from the stlport-era NDK build system and vkmark is Linux (X11/Wayland) only.
