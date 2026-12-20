#!/bin/sh
# Classic 2D X11 desktop on the phone KMS display (/dev/dri/card0).
# No GPU 3D: Xorg modesetting driver with glamor disabled (software drawing),
# display scanout by the sprd DRM display controller.
/root/kms-console/stop.sh 2>/dev/null || true
sleep 0.5
export DISPLAY=:0
if ! pgrep -x Xorg >/dev/null; then
  setsid nohup Xorg :0 -logfile /tmp/xorg.log >/tmp/xorg.out 2>&1 </dev/null &
  for i in $(seq 1 50); do [ -S /tmp/.X11-unix/X0 ] && break; sleep 0.2; done
fi
pgrep -x twm >/dev/null || setsid nohup twm >/tmp/twm.log 2>&1 </dev/null &
sleep 0.5
pgrep -x xterm >/dev/null || setsid nohup xterm -geometry 90x30+10+10 >/tmp/xterm.log 2>&1 </dev/null &
pgrep -x xclock >/dev/null || setsid nohup xclock -geometry 200x200-10+10 >/tmp/xclock.log 2>&1 </dev/null &
pgrep -x xeyes >/dev/null || setsid nohup xeyes -geometry 200x200-10-10 >/tmp/xeyes.log 2>&1 </dev/null &
echo "desktop running on :0 (Xorg pid $(pgrep -x Xorg | head -1))"
