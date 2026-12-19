#!/usr/bin/env bash
# Round 97 second (authorized) capture attempt: continuous sampler streaming.
#
# Starts /root/r97dumper.sh over its own SSH channel and keeps every byte on
# the host, then runs the collector with the single triangle workload.  The
# sampler stream survives a phone panic because it is already on the host.
set -u

PHONE="${PHONE:-root@192.168.42.1}"
HERE=$(cd "$(dirname "$0")" && pwd)
CAPTURE_DIR="${1:-$HERE/../../round97-capture-run2}"
mkdir -p "$CAPTURE_DIR"
CAPTURE_DIR=$(cd "$CAPTURE_DIR" && pwd)
STREAM_LOG="$CAPTURE_DIR/sampler-stream.log"
COLLECTOR="$HERE/round97-collector.sh"
TEST_CMD='cd /opt/vk-a64 && unset PVR_3D_RAW PVR_ZERO_3D_REGS; PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=1 VK_ICD_FILENAMES=/opt/vk-a64/pvr_icd.json PVR_DUMP_STREAM=1 exec timeout -k 5 40 stdbuf -oL -eL /root/r92-parent/vk-triangle-diag 2>&1'

SSH="ssh -o BatchMode=yes -o ConnectTimeout=8"
SHORT="timeout 20 ssh -o BatchMode=yes -o ConnectTimeout=8 $PHONE"

echo "== start sampler stream =="
rm -f /tmp/r97dump.stop
$SSH "$PHONE" 'rm -f /tmp/r97dump.stop; bash /root/r97dumper.sh' > "$STREAM_LOG" 2>&1 &
DPID=$!
sleep 1
kill -0 "$DPID" 2>/dev/null && echo "dumper channel pid=$DPID -> $STREAM_LOG" || echo "dumper channel died early"

echo "== arm recorder + sampler (interval 1000 us) =="
$SHORT '
  echo 32 > /sys/module/pvrsrvkm/parameters/event_recorder_max
  echo 0 > /sys/module/pvrsrvkm/parameters/event_recorder_enable
  echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable
  echo 1000 > /sys/module/pvrsrvkm/parameters/smem_sampler_interval_us
  echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_page
  echo 1 > /sys/module/pvrsrvkm/parameters/event_recorder_enable
  echo 1 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable
  head -1 /sys/module/pvrsrvkm/parameters/smem_sampler
' || echo "arm failed (phone unreachable?)"

echo "== run collector =="
"$COLLECTOR" --capture-dir "$CAPTURE_DIR" --force \
    --duration 90 --poll 1 --test-timeout 40 \
    --sampler-path /nonexistent/smem_sampler \
    --test-cmd "$TEST_CMD"

echo "== stop sampler stream =="
$SHORT 'touch /tmp/r97dump.stop; echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable; echo 0 > /sys/module/pvrsrvkm/parameters/event_recorder_enable' 2>/dev/null \
    || echo "phone unreachable (panic?); stream log already saved"
sleep 1
kill "$DPID" 2>/dev/null
wait "$DPID" 2>/dev/null

echo "capture: $CAPTURE_DIR"
ls -l "$STREAM_LOG"
