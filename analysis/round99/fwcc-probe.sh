#!/bin/bash
# Round 99: dump firmware context state at 3D kick time via kprobe fetchargs.
#
# Usage: fwcc-probe.sh '<fetchargs spec>' <label> '<remote test command>'
#   spec  : kprobe fetchargs after the function name, e.g.
#           'fwcc=+0x78(%x0):x64 flags=+0x1c(+0x78(%x0)):u32'
#   label : output file name (round99/<label>.log)
#   cmd   : shell command to run on the phone while the probe is armed
#
# Requires: tracefs on the phone, kprobe support for %xN and nested deref
# (verified on this 4.14 kernel), and no other user of kprobe_events.
set -uo pipefail
PHONE=root@192.168.42.1
SPEC="${1:?fetchargs spec}"
LABEL="${2:?label}"
TEST_CMD="${3:?remote test command}"
OUT_DIR="${OUT_DIR:-$(dirname "$0")}"
mkdir -p "$OUT_DIR"

ssh "$PHONE" 'bash -s' <<EOF > "$OUT_DIR/$LABEL.log" 2>&1
K=/sys/kernel/tracing
echo 0 > \$K/tracing_on
echo '-:fwcc3d' >> \$K/kprobe_events 2>/dev/null
echo 'p:fwcc3d PVRSRVRGXKickTA3DKM $SPEC' >> \$K/kprobe_events || { echo "PROBE-LOAD-FAILED"; exit 3; }
echo 1 > \$K/events/kprobes/fwcc3d/enable || { echo "PROBE-ENABLE-FAILED"; exit 4; }
echo > \$K/trace
echo 1 > \$K/tracing_on
$TEST_CMD
echo 0 > \$K/tracing_on
echo 0 > \$K/events/kprobes/fwcc3d/enable
echo '---- TRACE ----'
cat \$K/trace
echo '---- END TRACE ----'
echo '-:fwcc3d' >> \$K/kprobe_events
EOF

rc=$?
echo "saved $OUT_DIR/$LABEL.log (rc=$rc)"
grep -m 5 'fwcc3d' "$OUT_DIR/$LABEL.log" || true
