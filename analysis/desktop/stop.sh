#!/bin/sh
for c in twm xterm xclock xeyes; do pkill -x $c 2>/dev/null; done
pkill -x Xorg 2>/dev/null
sleep 1
/root/kms-console/start.sh
