#!/usr/bin/env bash
# Round 97 hardware run helper (host side).
#
# Preconditions (checked):
#   * phone reachable over SSH
#   * loaded pvrsrvkm file is candidates/pvrsrvkm-smem-sampler-6d13bf90.ko
#     (cold-boot swap already done)
#   * sampler parameter present and not frozen
#
# Actions:
#   * arm the event recorder and the shared-memory sampler (runtime params)
#   * run the Round 97 collector with the instrumented triangle
#   * disarm sampler/recorder afterwards
#
# Never touches /proc/pvr/gpu00/debug_dump.
set -u

PHONE="${PHONE:-root@192.168.42.1}"
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
CAPTURE_DIR="${1:-$ROOT/round97-capture}"
CANDIDATE="$ROOT/candidates/pvrsrvkm-smem-sampler-6d13bf90.ko"
CANDIDATE_SHA=$(sha256sum "$CANDIDATE" | cut -d' ' -f1)
COLLECTOR="$HERE/round97-collector.sh"
TEST_CMD='cd /opt/vk-a64 && unset PVR_3D_RAW PVR_ZERO_3D_REGS; PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=1 VK_ICD_FILENAMES=/opt/vk-a64/pvr_icd.json PVR_DUMP_STREAM=1 exec timeout -k 5 40 stdbuf -oL -eL /root/r92-parent/vk-triangle-diag 2>&1'

S="timeout 20 ssh -o BatchMode=yes -o ConnectTimeout=8 $PHONE"

echo "== preflight =="
$S '
  uname -r
  [ -e /sys/module/pvrsrvkm/parameters/smem_sampler ] || { echo "NO SAMPLER PARAM"; exit 3; }
  echo "sampler_enable=$(cat /sys/module/pvrsrvkm/parameters/smem_sampler_enable)"
  echo "sampler_interval_us=$(cat /sys/module/pvrsrvkm/parameters/smem_sampler_interval_us)"
  echo "sampler_page=$(cat /sys/module/pvrsrvkm/parameters/smem_sampler_page)"
  echo "recorder_enable=$(cat /sys/module/pvrsrvkm/parameters/event_recorder_enable 2>/dev/null || echo n/a)"
  sha256sum /lib/modules/$(uname -r)/extra/android/pvrsrvkm.ko
' || exit 1

echo "expected candidate sha256: $CANDIDATE_SHA"

echo "== arm recorder + sampler =="
$S '
  echo 32 > /sys/module/pvrsrvkm/parameters/event_recorder_max
  echo 0 > /sys/module/pvrsrvkm/parameters/event_recorder_enable
  echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable
  echo 500 > /sys/module/pvrsrvkm/parameters/smem_sampler_interval_us
  echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_page
  echo 1 > /sys/module/pvrsrvkm/parameters/event_recorder_enable
  echo 1 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable
  sleep 1
  head -2 /sys/module/pvrsrvkm/parameters/smem_sampler
' || exit 1

echo "== run collector =="
"$COLLECTOR" --capture-dir "$CAPTURE_DIR" --force \
    --duration 90 --poll 1 --test-timeout 40 \
    --candidate "$CANDIDATE" \
    --test-cmd "$TEST_CMD"

echo "== disarm =="
$S '
  echo 0 > /sys/module/pvrsrvkm/parameters/event_recorder_enable 2>/dev/null
  echo 0 > /sys/module/pvrsrvkm/parameters/smem_sampler_enable 2>/dev/null
  echo "sampler_enable=$(cat /sys/module/pvrsrvkm/parameters/smem_sampler_enable)"
  head -1 /sys/module/pvrsrvkm/parameters/smem_sampler
'

echo "capture: $CAPTURE_DIR"
