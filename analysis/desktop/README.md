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
