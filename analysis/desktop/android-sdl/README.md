# SDL 3D cube on Android (full screen via KMS)

Goal: run our own SDL C program as a plain root binary on Android and take the
whole screen with it (no APK).

- `sdl3d.c`: SDL2 software-rendered rotating shaded cube at 720x1600 with a
  `HAVE_KMS` block that presents the SDL window surface through the legacy
  DRM/KMS API (raw ioctls from the NDK UAPI headers, `mmap64` because a
  32-bit `off_t` truncates dumb-buffer offsets above 4 GiB).
- `build_android.sh`: builds SDL2 2.30.9 statically with NDK r26d
  (`armeabi-v7a`, API 21) and links the demo against it.
- `run_android.sh`: pushes the binary, stops SurfaceFlinger and the composer
  HAL (`vendor.hwcomposer-2-1`) so our process can be DRM master, runs the
  cube for N seconds, then restores both services.

Notes:
- Android's display stack is SurfaceFlinger; a plain binary cannot get a
  window, so the only no-APK route is taking over the display via KMS.
- `SDL_VIDEODRIVER=dummy` is used because the Android SDL video driver needs
  a surface from the app framework; SDL does the 3D rendering into the window
  surface and the KMS block scans it out.
- `libc++_shared.so` from the NDK sysroot is pushed alongside because it is
  not in the default linker namespace of a shell binary.
