# Full Debian desktop as a native Android app window

The Debian rootfs lives on the SD card (`/dev/mmcblk1`). From Android (root)
it is mounted read-write, `/dev`, `/proc`, `/sys`, `/dev/pts` and Android
`/data` are bind-mounted in, and the system is entered with `chroot`.

Inside the chroot:

- `Xvfb :1 -screen 0 720x1600x24` with twm, xterm and xclock,
- `desktop_stream.py` captures the root window with `xwd` ~10 times per
  second and writes a 16-byte header (magic `0x47455331`, sequence, width,
  height) plus the raw BGRA rows to
  `/mnt/android-data/data/org.ge8322.desktop/files/frame.bin`
  (atomic rename, so the reader never sees a torn frame).

Outside, `org.ge8322.desktop` is our own native Android app
(`viewer/main.c`, NativeActivity, no Java): it mmaps the frame file,
uploads it as a GLES texture and draws it full screen with a BGRA swizzle
and a vertical flip. This is a direct SurfaceFlinger window rendered by the
PowerVR GPU - no VNC, no HTTP, no browser.

Screenshot: `native-desktop-window.png`.

Build: `build_viewer.sh` (NDK r26d + build-tools r34 + the phone's
`framework-res.apk` for `aapt2 link`).
