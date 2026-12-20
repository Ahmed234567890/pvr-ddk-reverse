#!/bin/bash
# Push the SDL 3D cube to the phone, take the screen from SurfaceFlinger,
# run it fullscreen through KMS, then give the screen back.
set -euo pipefail
DEV=/home/ahmed/projects/android-dev
BIN=$DEV/sdl3d-android
DUR=${1:-60}

NDK=$(ls -d "$DEV"/android-ndk-r* | head -1)
adb push "$BIN" /data/local/tmp/sdl3d >/dev/null
adb push "$NDK/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/lib/arm-linux-androideabi/libc++_shared.so" /data/local/tmp/ >/dev/null
adb shell chmod 755 /data/local/tmp/sdl3d
echo "== stopping SurfaceFlinger and the composer HAL"
adb shell "stop surfaceflinger; stop vendor.hwcomposer-2-1" || true
sleep 2
echo "== running cube for ${DUR}s"
adb shell "cd /data/local/tmp && LD_LIBRARY_PATH=/data/local/tmp SDL_VIDEODRIVER=dummy SDL_KMS=1 timeout $DUR ./sdl3d" || true
echo "== restoring SurfaceFlinger and the composer HAL"
adb shell "start vendor.hwcomposer-2-1; start surfaceflinger" || adb reboot
