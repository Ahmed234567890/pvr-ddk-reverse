# 2D X11 desktop on the phone KMS display

The phone screen now runs a classic X11 desktop (twm + xterm + xclock +
xeyes) on the sprd DRM display controller (`/dev/dri/card0`), with no GPU
3D involvement:

- `Xorg :0` with the modesetting driver, `Option "kmsdev"
  "/dev/dri/card0"` and `Option "AccelMethod" "none"` (glamor disabled).
- Xorg probes `/dev/dri/card1` (the PowerVR GPU) at startup but cannot take
  it (logind refuses), so no GPU client is created (verified: the
  pvr_dump kick counter does not move).
- `kms-console` is stopped while X owns the display; `stop.sh` restores it.
- Screenshot: `desktop-x11-twm.png` (720x1600, root window captured with
  `xwd`, converted with a small Python decoder).

Packages installed on the phone: `xserver-xorg-core`,
`xserver-xorg-input-libinput`, `twm`, `xterm`, `x11-utils`, `x11-apps`.

Usage on the phone: `/root/desktop/start.sh` / `/root/desktop/stop.sh`.

## Working full-desktop path: Xvfb + KMS presenter

Xorg's own modesetting driver leaves the DSI panel black on this phone even
though the DPU scans out a buffer with the desktop content and the plane
state matches the working console exactly. The working arrangement is:

- `Xvfb :1 -screen 0 720x1600x24` with twm/xterm/xclock/xeyes,
- `kms_present :1` (source in `kmstest/kms_present.c`): opens card0, sets
  the DSI mode with the legacy `drmModeSetCrtc` path (the same one
  kms-console uses), and copies the Xvfb root window into the dumb buffer
  every 100 ms.

This is **software rendering** (Xvfb rasterises on the CPU, the presenter
copies with the CPU); only the display scanout is hardware. The PowerVR
GPU is not involved.
