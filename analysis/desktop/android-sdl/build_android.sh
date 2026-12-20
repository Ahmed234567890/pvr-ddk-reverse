#!/bin/bash
# Cross-build SDL2 (static) and the SDL 3D cube demo for Android armeabi-v7a.
set -euo pipefail
DEV=/home/ahmed/projects/android-dev
NDK=$(ls -d "$DEV"/android-ndk-r* 2>/dev/null | head -1)
[ -n "$NDK" ] || { echo "NDK missing"; exit 1; }
SDL_SRC=$DEV/SDL2-2.30.9
SDL_BUILD=$DEV/sdl-build
ABI=armeabi-v7a
API=21
TOOL=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin
CC=$TOOL/armv7a-linux-androideabi$API-clang

if [ ! -f "$SDL_BUILD/libSDL2.a" ]; then
    cmake -S "$SDL_SRC" -B "$SDL_BUILD" -G Ninja \
        -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
        -DANDROID_ABI=$ABI -DANDROID_PLATFORM=android-$API \
        -DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_TEST=OFF \
        -DCMAKE_BUILD_TYPE=Release
    cmake --build "$SDL_BUILD" -j8
fi

"$CC" -O2 -DHAVE_KMS=1 -o "$DEV/sdl3d-android" \
    "$DEV/sdl3d/main.c" \
    -I"$SDL_SRC/include" -I"$SDL_BUILD/include" \
    "$SDL_BUILD/libSDL2.a" \
    -llog -landroid -lEGL -lGLESv2 -lGLESv1_CM -lOpenSLES -static-libstdc++ -lc++ -lc++abi -lm -ldl
echo "built $DEV/sdl3d-android"
