#!/usr/bin/env bash
# =============================================================================
# round97-collector.sh - host-side evidence collector for the PowerVR GE8322
#                        Round 97 pre-HWR shared-memory sampler run
#
#   Derived from tools/round97-collector.sh (same design and guarantees) with
#   one extra channel: /sys/module/pvrsrvkm/parameters/smem_sampler.  When the
#   sampler header has been seen, the collector also dumps every readout page
#   at the end by writing smem_sampler_page and re-reading smem_sampler.
#   /proc/pvr/gpu00/debug_dump is NEVER read.
#
# WHY
#   A GPU test on the phone can hang the GPU and end in a watchdog reset. Any
#   log kept on the phone can be lost with the reset, so this script streams
#   every piece of evidence to the HOST over independent SSH channels while
#   the test runs.
#
# USAGE
#   ./round97-collector.sh [options]
#
#     --capture-dir DIR    output directory (default: round97-capture;
#                          dry-run default: a fresh mktemp directory)
#     --phone USER@HOST    SSH target (default: root@192.168.42.1)
#     --duration SEC       overall bound (default: 120; dry-run: 5)
#     --poll SEC           snapshot interval (default: 1)
#     --test-timeout SEC   remote timeout for the workload (default: 40)
#     --test-cmd CMD       remote command to run instead of the default
#                          vk-triangle invocation
#     --attach-pid PID     attach to an already running test (stream its
#                          stdout/stderr file descriptors; starts nothing)
#     --candidate PATH     candidate .ko whose hash is recorded in metadata
#                          (default: auto-match against ../candidates/*.ko)
#     --recorder-path P    event recorder parameter path
#                          (default: /sys/module/pvrsrvkm/parameters/event_recorder)
#     --fw-trace-path P    firmware trace path
#                          (default: /proc/pvr/gpu00/firmware_trace)
#     --sampler-path P     sampler readout parameter path
#                          (default: /sys/module/pvrsrvkm/parameters/smem_sampler)
#     --sampler-page-path P sampler page selector path
#                          (default: /sys/module/pvrsrvkm/parameters/smem_sampler_page)
#     --kernel-log         force the dmesg -w channel on
#     --no-kernel-log      disable the dmesg -w channel
#     --read-timeout SEC   per-file remote read timeout (default: 2)
#     --ssh-timeout SEC    hard per-read SSH timeout on the host (default: 6)
#     --dry-run            no GPU workload: collect firmware_trace snapshots
#                          and the (absent) event recorder for a few seconds
#                          into a temporary capture dir
#     --force              allow a non-empty capture directory
#     -h, --help
#
#   Environment: PHONE, SSH_OPTS (extra ssh options, whitespace separated),
#   CANDIDATE_KO.
#
# EXAMPLES
#   ./round97-collector.sh --capture-dir ../round97-capture
#   ./round97-collector.sh --dry-run
#
# OUTPUT (capture dir)
#   userspace.log       test stdout+stderr, streamed live from the phone
#   event-recorder.log  timestamped snapshots of the recorder parameter
#   firmware-trace.log  timestamped snapshots of /proc/pvr/gpu00/firmware_trace
#   sampler.log         timestamped snapshots of smem_sampler (page 0)
#   sampler-pages.log   end-of-run full page dump (page selector written)
#   kernel.log          streamed dmesg -w (optional)
#   collector.log       channel lifecycle, SSH exits, read errors
#   metadata.txt        start/end time, phone identity, module/candidate hash,
#                       poll interval, end reason, per-log hashes
#
# DESIGN NOTES
#   * Channels: the workload holds one SSH connection; snapshots use two
#     short-lived SSH connections per tick (one per file) so a blocked
#     firmware_trace read cannot delay the event recorder and vice versa;
#     dmesg -w holds another.  There is NO reconnect loop: when a channel
#     dies the collector records the exit status and stops - a reconnect
#     would not prove the original test continued.
#   * Reads are non-destructive: only cat of the two files above.  The event
#     recorder getter copies a 32-entry static ring under a seqlock, touches
#     no GPU state and at most one page; firmware_trace is a plain proc dump
#     (measured ~4 ms when empty on this phone).  At 1 Hz the cost is
#     negligible and gives one sample per scheduler window.
#     /proc/pvr/gpu00/debug_dump is NEVER read (it can hang the driver).
#   * Every snapshot is a complete bounded dump, so consecutive snapshots
#     repeat; deduplicate offline by hashing the body between SNAP markers.
#   * Evidence is written to host files as it arrives (append/redirect on the
#     host); killing the collector or losing SSH keeps all bytes already
#     received.
# =============================================================================

set -u

VERSION="1.0-round97"

# ---- defaults ---------------------------------------------------------------
PHONE="${PHONE:-root@192.168.42.1}"
CAPTURE_DIR="round97-capture"
CAPTURE_DIR_SET=0
DURATION=""
POLL=1
TEST_TIMEOUT=40
TEST_CMD=""
ATTACH_PID=""
CANDIDATE="${CANDIDATE_KO:-}"
RECORDER_PATH="/sys/module/pvrsrvkm/parameters/event_recorder"
FW_TRACE_PATH="/proc/pvr/gpu00/firmware_trace"
SAMPLER_PATH="/sys/module/pvrsrvkm/parameters/smem_sampler"
SAMPLER_PAGE_PATH="/sys/module/pvrsrvkm/parameters/smem_sampler_page"
KERNEL_LOG=""
READ_TIMEOUT=2
SSH_HARD_TIMEOUT=6
DRY_RUN=0
FORCE=0
SSH_OPTS="${SSH_OPTS:-}"

REMOTE_PID_FILE="/tmp/round97-test.pid"
REMOTE_WRAPPER="/tmp/round97-test.sh"
REMOTE_ATTACH="/tmp/round97-attach.sh"

SCRIPT_PATH=$(readlink -f "$0" 2>/dev/null || printf '%s' "$0")
SCRIPT_DIR=$(dirname "$SCRIPT_PATH")
PROJECT_ROOT=$(dirname "$SCRIPT_DIR")

FINALIZED=0
END_REASON="incomplete"
ABORT=0
KERNEL_PID=""
TEST_PID=""
SNAP_PID=""
SSH_OK=0

# ---- helpers ----------------------------------------------------------------
die() {
    printf 'round97-collector: %s\n' "$*" >&2
    exit 64
}

need2() {
    if [ "$#" -lt 2 ]; then
        die "$1 requires an argument"
    fi
}

is_uint() {
    case "$1" in
        ''|*[!0-9]*) return 1 ;;
        *) return 0 ;;
    esac
}

host_ts() {
    date +%Y-%m-%dT%H:%M:%S.%N%z
}

clog() {
    printf '[%s] %s\n' "$(host_ts)" "$*" >> "$COLLECTOR_LOG"
}

put_meta() {
    printf '%s=%s\n' "$1" "$2" >> "$METADATA"
}

usage() {
    sed -n '/^# USAGE/,/^# OUTPUT/p' "$0" | sed 's/^# \{0,1\}//'
}

# ssh with the project's standard non-interactive options.
ssh_cmd() {
    # SSH_OPTS is intentionally word-split.
    # shellcheck disable=SC2086
    ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=10 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" "$1"
}

# Wait for a child, but never forever.  $1 pid, $2 seconds.
wait_pid_bounded() {
    local pid=$1 limit=$2 i=0
    while kill -0 "$pid" 2>/dev/null; do
        if [ "$i" -ge $((limit * 5)) ]; then
            clog "wait_pid_bounded: pid $pid did not exit in ${limit}s, terminating"
            kill -TERM "$pid" 2>/dev/null
            sleep 1
            kill -KILL "$pid" 2>/dev/null
            break
        fi
        sleep 0.2
        i=$((i + 1))
    done
    wait "$pid" 2>/dev/null
    return 0
}

# ---- argument parsing -------------------------------------------------------
while [ "$#" -gt 0 ]; do
    case "$1" in
        --capture-dir)   need2 "$@"; CAPTURE_DIR=$2; CAPTURE_DIR_SET=1; shift 2 ;;
        --phone)         need2 "$@"; PHONE=$2; shift 2 ;;
        --duration)      need2 "$@"; DURATION=$2; shift 2 ;;
        --poll)          need2 "$@"; POLL=$2; shift 2 ;;
        --test-timeout)  need2 "$@"; TEST_TIMEOUT=$2; shift 2 ;;
        --test-cmd)      need2 "$@"; TEST_CMD=$2; shift 2 ;;
        --attach-pid)    need2 "$@"; ATTACH_PID=$2; shift 2 ;;
        --candidate)     need2 "$@"; CANDIDATE=$2; shift 2 ;;
        --recorder-path) need2 "$@"; RECORDER_PATH=$2; shift 2 ;;
        --fw-trace-path) need2 "$@"; FW_TRACE_PATH=$2; shift 2 ;;
        --sampler-path)  need2 "$@"; SAMPLER_PATH=$2; shift 2 ;;
        --sampler-page-path) need2 "$@"; SAMPLER_PAGE_PATH=$2; shift 2 ;;
        --read-timeout)  need2 "$@"; READ_TIMEOUT=$2; shift 2 ;;
        --ssh-timeout)   need2 "$@"; SSH_HARD_TIMEOUT=$2; shift 2 ;;
        --kernel-log)    KERNEL_LOG=1; shift ;;
        --no-kernel-log) KERNEL_LOG=0; shift ;;
        --dry-run)       DRY_RUN=1; shift ;;
        --force)         FORCE=1; shift ;;
        -h|--help)       usage; exit 0 ;;
        *)               die "unknown option: $1 (try --help)" ;;
    esac
done

# ---- validate / derive ------------------------------------------------------
for pair in "duration:$DURATION" "poll:$POLL" "test-timeout:$TEST_TIMEOUT" \
            "read-timeout:$READ_TIMEOUT" "ssh-timeout:$SSH_HARD_TIMEOUT"; do
    name=${pair%%:*}
    value=${pair#*:}
    [ -n "$value" ] || continue
    is_uint "$value" || die "--$name must be a non-negative integer (got '$value')"
done
[ "$POLL" -gt 0 ] || die "--poll must be > 0"
[ "$READ_TIMEOUT" -gt 0 ] || die "--read-timeout must be > 0"
[ "$SSH_HARD_TIMEOUT" -gt "$READ_TIMEOUT" ] || \
    die "--ssh-timeout ($SSH_HARD_TIMEOUT) must be greater than --read-timeout ($READ_TIMEOUT)"
[ -z "$ATTACH_PID" ] || is_uint "$ATTACH_PID" || die "--attach-pid must be a PID number"

if [ "$DRY_RUN" -eq 1 ]; then
    [ -z "$ATTACH_PID" ] || die "--dry-run cannot be combined with --attach-pid"
    DURATION=${DURATION:-5}
    KERNEL_LOG=${KERNEL_LOG:-0}
    if [ "$CAPTURE_DIR_SET" -eq 0 ]; then
        CAPTURE_DIR=$(mktemp -d "${TMPDIR:-/tmp}/round97-dry.XXXXXX") || die "mktemp failed"
    fi
else
    DURATION=${DURATION:-120}
    KERNEL_LOG=${KERNEL_LOG:-1}
fi
[ "$DURATION" -gt 0 ] || die "--duration must be > 0"

if [ -z "$TEST_CMD" ] && [ -z "$ATTACH_PID" ]; then
    TEST_CMD="cd /opt/vk-a64 && PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=1 VK_ICD_FILENAMES=/opt/vk-a64/pvr_icd.json exec timeout -k 5 $TEST_TIMEOUT stdbuf -oL -eL ./vk-triangle"
fi

# ---- capture directory ------------------------------------------------------
mkdir -p "$CAPTURE_DIR" || die "cannot create capture dir '$CAPTURE_DIR'"
CAPTURE_DIR=$(cd "$CAPTURE_DIR" && pwd) || die "cannot resolve capture dir"
if [ "$FORCE" -eq 0 ] && [ -n "$(find "$CAPTURE_DIR" -mindepth 1 -maxdepth 1 2>/dev/null | head -n 1)" ]; then
    die "capture dir '$CAPTURE_DIR' is not empty (use --force or another --capture-dir)"
fi

USERSPACE_LOG="$CAPTURE_DIR/userspace.log"
EVENT_LOG="$CAPTURE_DIR/event-recorder.log"
FW_LOG="$CAPTURE_DIR/firmware-trace.log"
SAMPLER_LOG="$CAPTURE_DIR/sampler.log"
SAMPLER_PAGES_LOG="$CAPTURE_DIR/sampler-pages.log"
KERNEL_LOG_FILE="$CAPTURE_DIR/kernel.log"
COLLECTOR_LOG="$CAPTURE_DIR/collector.log"
METADATA="$CAPTURE_DIR/metadata.txt"

: > "$USERSPACE_LOG"
: > "$EVENT_LOG"
: > "$FW_LOG"
: > "$SAMPLER_LOG"
: > "$SAMPLER_PAGES_LOG"
: > "$KERNEL_LOG_FILE"
: > "$COLLECTOR_LOG"
: > "$METADATA"

START_TS=$(host_ts)
START_EPOCH=$(date +%s)

clog "round97-collector $VERSION start (dry_run=$DRY_RUN phone=$PHONE capture=$CAPTURE_DIR)"

# ---- metadata: start block --------------------------------------------------
{
    printf '# round97 capture metadata (key=value; later duplicate keys win)\n'
    printf 'script=%s\n' "$SCRIPT_PATH"
    printf 'version=%s\n' "$VERSION"
    printf 'host=%s\n' "$(hostname 2>/dev/null)"
    printf 'host_uname=%s\n' "$(uname -a)"
    printf 'start_host_time=%s\n' "$START_TS"
    printf 'start_epoch=%s\n' "$START_EPOCH"
    printf 'phone=%s\n' "$PHONE"
    printf 'poll_interval_s=%s\n' "$POLL"
    printf 'max_duration_s=%s\n' "$DURATION"
    printf 'test_timeout_s=%s\n' "$TEST_TIMEOUT"
    printf 'read_timeout_s=%s\n' "$READ_TIMEOUT"
    printf 'ssh_hard_timeout_s=%s\n' "$SSH_HARD_TIMEOUT"
    printf 'recorder_path=%s\n' "$RECORDER_PATH"
    printf 'firmware_trace_path=%s\n' "$FW_TRACE_PATH"
    printf 'sampler_path=%s\n' "$SAMPLER_PATH"
    printf 'sampler_page_path=%s\n' "$SAMPLER_PAGE_PATH"
    printf 'kernel_log_channel=%s\n' "$([ "$KERNEL_LOG" -eq 1 ] && printf 'dmesg -w' || printf 'disabled')"
    printf 'dry_run=%s\n' "$DRY_RUN"
    printf 'test_mode=%s\n' "$([ "$DRY_RUN" -eq 1 ] && printf 'dry-run' || { [ -n "$ATTACH_PID" ] && printf 'attach:%s' "$ATTACH_PID" || printf 'start'; })"
    printf 'test_cmd=%s\n' "$([ "$DRY_RUN" -eq 1 ] && printf 'n/a' || printf '%s' "${TEST_CMD:-n/a}")"
    printf 'end_reason=in-progress\n'
} >> "$METADATA"

# ---- initial phone probe ----------------------------------------------------
# One SSH connection gathers identity and module hashes.  Never touches
# debug_dump.
PROBE_CMD='
echo "UNAME:$(uname -a)"
echo "HOSTNAME:$(hostname 2>/dev/null)"
echo "MODULE_PRESENT:$([ -e /sys/module/pvrsrvkm ] && echo yes || echo no)"
'
PROBE_CMD+='echo "RECORDER_PRESENT:$([ -e '"$RECORDER_PATH"' ] && echo yes || echo no)"
'
PROBE_CMD+='echo "FTRACE_PRESENT:$([ -e '"$FW_TRACE_PATH"' ] && echo yes || echo no)"
'
PROBE_CMD+='echo "SAMPLER_PRESENT:$([ -e '"$SAMPLER_PATH"' ] && echo yes || echo no)"
'
PROBE_CMD+='echo "SAMPLER_PAGE_PRESENT:$([ -e '"$SAMPLER_PAGE_PATH"' ] && echo yes || echo no)"
'
PROBE_CMD+='
for p in /lib/modules/$(uname -r)/extra/android/pvrsrvkm.ko \
         /lib/modules/$(uname -r)/extra/pvrsrvkm.ko \
         /vendor/lib/modules/pvrsrvkm.ko; do
    if [ -f "$p" ]; then
        echo "MODFILE:$p:$(sha256sum "$p" | cut -d" " -f1)"
    fi
done
'

PROBE_OUT=""
if PROBE_OUT=$(timeout --kill-after=2 30 ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=10 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" "$PROBE_CMD" 2>>"$COLLECTOR_LOG"); then
    SSH_OK=1
    clog "initial SSH probe ok"
else
    rc=$?
    clog "initial SSH probe FAILED rc=$rc"
    END_REASON="ssh-unreachable rc=$rc"
fi

if [ "$SSH_OK" -eq 1 ]; then
    phone_uname=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^UNAME://p' | head -n 1)
    phone_hostname=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^HOSTNAME://p' | head -n 1)
    phone_module_present=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^MODULE_PRESENT://p' | head -n 1)
    phone_recorder_present=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^RECORDER_PRESENT://p' | head -n 1)
    phone_ftrace_present=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^FTRACE_PRESENT://p' | head -n 1)
    phone_sampler_present=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^SAMPLER_PRESENT://p' | head -n 1)
    phone_sampler_page_present=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^SAMPLER_PAGE_PRESENT://p' | head -n 1)
    mod_path=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^MODFILE:\([^:]*\):.*$/\1/p' | head -n 1)
    mod_hash=$(printf '%s\n' "$PROBE_OUT" | sed -n 's/^MODFILE:[^:]*:\([0-9a-fA-F]*\)$/\1/p' | head -n 1)

    put_meta "phone_uname" "$phone_uname"
    put_meta "phone_hostname" "$phone_hostname"
    put_meta "phone_pvrsrvkm_present" "$phone_module_present"
    put_meta "phone_recorder_present_at_start" "$phone_recorder_present"
    put_meta "phone_firmware_trace_present_at_start" "$phone_ftrace_present"
    put_meta "phone_sampler_present_at_start" "${phone_sampler_present:-unknown}"
    put_meta "phone_sampler_page_present_at_start" "${phone_sampler_page_present:-unknown}"
    put_meta "phone_module_file" "${mod_path:-unreadable}"
    put_meta "phone_module_sha256" "${mod_hash:-unreadable}"

    # Candidate hash: explicit path, else auto-match the loaded module hash
    # against the local candidates directory.
    candidate_line="none"
    if [ -n "$CANDIDATE" ]; then
        if [ -r "$CANDIDATE" ]; then
            candidate_line="$CANDIDATE $(sha256sum "$CANDIDATE" | cut -d' ' -f1)"
        else
            candidate_line="$CANDIDATE unreadable"
        fi
    elif [ -n "$mod_hash" ] && [ -d "$PROJECT_ROOT/candidates" ]; then
        for cand in "$PROJECT_ROOT"/candidates/*.ko; do
            [ -f "$cand" ] || continue
            cand_hash=$(sha256sum "$cand" | cut -d' ' -f1)
            if [ "$cand_hash" = "$mod_hash" ]; then
                candidate_line="$cand $cand_hash match"
                break
            fi
        done
        [ "$candidate_line" = "none" ] && candidate_line="no local candidate matches $mod_hash"
    fi
    put_meta "candidate" "$candidate_line"
    clog "phone uname: $phone_uname"
    clog "recorder present: $phone_recorder_present; firmware_trace present: $phone_ftrace_present"
    clog "module hash: ${mod_hash:-unreadable}; candidate: $candidate_line"
else
    put_meta "phone_uname" "unreachable"
    put_meta "phone_module_sha256" "unreachable"
    put_meta "candidate" "unreachable"
fi

# ---- snapshot reader --------------------------------------------------------
# One non-destructive read of one file over its own SSH channel.  The remote
# read is bounded by READ_TIMEOUT, the local SSH by SSH_HARD_TIMEOUT.  Output
# is appended to the per-channel log with a host timestamp marker; a partial
# read is kept verbatim.
snapshot_one() {
    local name=$1 path=$2 log=$3
    local ts rc bytes state tmp lastbyte
    ts=$(host_ts)
    tmp=$(mktemp "${TMPDIR:-/tmp}/round97-snap.XXXXXX") || {
        clog "snapshot_one($name): mktemp failed"
        return 1
    }
    # shellcheck disable=SC2086
    timeout --kill-after=2 "$SSH_HARD_TIMEOUT" \
        ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=5 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" \
        "if [ -e '$path' ]; then timeout '$READ_TIMEOUT' cat '$path'; else exit 66; fi" \
        > "$tmp" 2>>"$COLLECTOR_LOG"
    rc=$?
    bytes=$(wc -c < "$tmp")
    case "$rc" in
        0)       state=present ;;
        66)      state=absent ;;
        124|137) state=timeout ;;
        255)     state=ssh-error ;;
        *)       state=error ;;
    esac
    {
        printf '### SNAP %s src=%s path=%s rc=%d bytes=%d state=%s\n' \
            "$ts" "$name" "$path" "$rc" "$bytes" "$state"
        if [ "$bytes" -gt 0 ]; then
            cat "$tmp"
            lastbyte=$(tail -c 1 "$tmp" | od -An -tu1 | tr -d ' \n')
            [ "$lastbyte" = "10" ] || printf '\n'
        fi
    } >> "$log"
    rm -f "$tmp"
    return 0
}

# All three files at once, each in its own SSH channel; wait for all so ticks
# never overlap.
snapshot_pair() {
    snapshot_one "event-recorder" "$RECORDER_PATH" "$EVENT_LOG" &
    local p1=$!
    snapshot_one "firmware-trace" "$FW_TRACE_PATH" "$FW_LOG" &
    local p2=$!
    snapshot_one "smem-sampler" "$SAMPLER_PATH" "$SAMPLER_LOG" &
    local p3=$!
    wait "$p1"
    wait "$p2"
    wait "$p3"
}

# One tick: the pair plus sleep to keep the POLL cadence.
snapshot_tick() {
    local t0 t1 rem_ms
    t0=$(date +%s%N)
    snapshot_pair
    t1=$(date +%s%N)
    rem_ms=$(( POLL * 1000 - (t1 - t0) / 1000000 ))
    if [ "$rem_ms" -gt 0 ]; then
        sleep "$(printf '%d.%03d' $((rem_ms / 1000)) $((rem_ms % 1000)))"
    fi
}

# Runs until SIGUSR1 (or until the main shell disappears).
snapshot_loop() {
    SNAP_STOP=0
    trap 'SNAP_STOP=1' USR1
    while [ "$SNAP_STOP" -eq 0 ] && kill -0 "$$" 2>/dev/null; do
        snapshot_tick
    done
}

# ---- kernel log channel -----------------------------------------------------
start_kernel_log() {
    if [ "$KERNEL_LOG" -ne 1 ]; then
        printf '### HOST %s kernel log channel disabled\n' "$(host_ts)" >> "$KERNEL_LOG_FILE"
        clog "kernel-log channel disabled"
        return 0
    fi
    printf '### HOST %s kernel log channel start: dmesg -w over SSH\n' "$(host_ts)" >> "$KERNEL_LOG_FILE"
    # shellcheck disable=SC2086
    ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=10 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" \
        "exec timeout -k 5 $((DURATION + 10)) dmesg -w" \
        >> "$KERNEL_LOG_FILE" 2>&1 &
    KERNEL_PID=$!
    clog "kernel-log channel started pid=$KERNEL_PID"
}

# ---- test / attach channel --------------------------------------------------
build_attach_wrapper() {
    local bound=$((DURATION + 10))
    cat <<EOF
P=$ATTACH_PID
[ -d /proc/\$P ] || { echo "attach: pid \$P is not running" >&2; exit 1; }
A1=\$(readlink /proc/\$P/fd/1 2>/dev/null)
A2=\$(readlink /proc/\$P/fd/2 2>/dev/null)
FDS="/proc/\$P/fd/1"
[ -n "\$A2" ] && [ "\$A1" != "\$A2" ] && FDS="\$FDS /proc/\$P/fd/2"
timeout -k 5 $bound tail -n +1 -f \$FDS &
T=\$!
while kill -0 \$P 2>/dev/null; do sleep 0.5; done
kill \$T 2>/dev/null
wait \$T 2>/dev/null
exit 0
EOF
}

start_test_channel() {
    local wrapper b64 remote
    if [ -n "$ATTACH_PID" ]; then
        wrapper=$(build_attach_wrapper)
        b64=$(printf '%s' "$wrapper" | base64 -w0)
        remote="printf %s $b64 | base64 -d > $REMOTE_ATTACH && if command -v setsid >/dev/null 2>&1; then exec setsid --wait sh $REMOTE_ATTACH; else exec sh $REMOTE_ATTACH; fi"
        printf '### HOST %s attach channel start pid=%s\n' "$(host_ts)" "$ATTACH_PID" >> "$USERSPACE_LOG"
    else
        wrapper="echo \$\$ > $REMOTE_PID_FILE
$TEST_CMD
echo \"@@ TEST-WRAPPER-EXIT rc=\$?\"
"
        b64=$(printf '%s' "$wrapper" | base64 -w0)
        remote="rm -f $REMOTE_PID_FILE $REMOTE_WRAPPER; printf %s $b64 | base64 -d > $REMOTE_WRAPPER && if command -v setsid >/dev/null 2>&1; then exec setsid --wait sh $REMOTE_WRAPPER; else exec sh $REMOTE_WRAPPER; fi"
        printf '### HOST %s test channel start\n' "$(host_ts)" >> "$USERSPACE_LOG"
        printf '### HOST %s test cmd: %s\n' "$(host_ts)" "$TEST_CMD" >> "$USERSPACE_LOG"
    fi
    # shellcheck disable=SC2086
    ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=10 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" "$remote" \
        >> "$USERSPACE_LOG" 2>&1 &
    TEST_PID=$!
    clog "test channel started pid=$TEST_PID mode=$([ -n "$ATTACH_PID" ] && printf attach || printf start)"
}

# Best-effort cleanup of the remote workload after an abort.  Only used when
# this script started the workload (never for --attach-pid).
remote_kill_test() {
    [ -z "$ATTACH_PID" ] || return 0
    local cleanup
    cleanup="p=\$(cat $REMOTE_PID_FILE 2>/dev/null)
if [ -n \"\$p\" ]; then
    kill -TERM -- \"-\$p\" 2>/dev/null || kill -TERM \"\$p\" 2>/dev/null
    sleep 1
    kill -KILL -- \"-\$p\" 2>/dev/null
fi
rm -f $REMOTE_PID_FILE $REMOTE_WRAPPER"
    # shellcheck disable=SC2086
    timeout --kill-after=2 10 ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=5 \
        "$PHONE" "$cleanup" >> "$COLLECTOR_LOG" 2>&1
    clog "remote test cleanup rc=$?"
}

# Dump every sampler readout page by writing the page selector and re-reading
# the read-only getter.  Bounded: one page per SSH command, each with the same
# remote read timeout and host SSH timeout as the periodic snapshots.  The page
# selector is restored to 0 afterwards.  Never runs after SSH loss (the phone
# may have rebooted and the module would be gone).
dump_sampler_pages() {
    local hdr pages page out rc bytes
    hdr=$(grep -h '^SMPHDR ' "$SAMPLER_LOG" 2>/dev/null | tail -n 1)
    if [ -z "$hdr" ]; then
        printf '### HOST %s sampler page dump skipped: no SMPHDR seen\n' "$(host_ts)" >> "$SAMPLER_PAGES_LOG"
        clog "sampler page dump skipped: no SMPHDR seen"
        return 0
    fi
    pages=$(printf '%s\n' "$hdr" | sed -n 's/.* pages=\([0-9]*\).*/\1/p')
    case "$pages" in
        ''|*[!0-9]*) pages=0 ;;
    esac
    printf '### HOST %s sampler header: %s\n' "$(host_ts)" "$hdr" >> "$SAMPLER_PAGES_LOG"
    clog "sampler page dump start pages=$pages"
    for page in $(seq 0 $((pages - 1))); do
        out=$(mktemp "${TMPDIR:-/tmp}/round97-page.XXXXXX") || break
        # shellcheck disable=SC2086
        timeout --kill-after=2 "$SSH_HARD_TIMEOUT" \
            ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=5 \
            -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" \
            "if [ -w '$SAMPLER_PAGE_PATH' ]; then echo '$page' > '$SAMPLER_PAGE_PATH'; fi; if [ -e '$SAMPLER_PATH' ]; then timeout '$READ_TIMEOUT' cat '$SAMPLER_PATH'; else exit 66; fi" \
            > "$out" 2>>"$COLLECTOR_LOG"
        rc=$?
        bytes=$(wc -c < "$out")
        {
            printf '### SMPAGE %s page=%s rc=%d bytes=%d\n' "$(host_ts)" "$page" "$rc" "$bytes"
            if [ "$bytes" -gt 0 ]; then
                cat "$out"
                [ "$(tail -c 1 "$out" | od -An -tu1 | tr -d ' \n')" = "10" ] || printf '\n'
            fi
        } >> "$SAMPLER_PAGES_LOG"
        rm -f "$out"
    done
    # shellcheck disable=SC2086
    timeout --kill-after=2 "$SSH_HARD_TIMEOUT" \
        ssh $SSH_OPTS -o BatchMode=yes -o ConnectTimeout=5 \
        -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$PHONE" \
        "echo 0 > '$SAMPLER_PAGE_PATH' 2>/dev/null" >> "$COLLECTOR_LOG" 2>&1
    clog "sampler page dump done"
}

# ---- finalize ---------------------------------------------------------------
finalize() {
    [ "$FINALIZED" -eq 0 ] || return 0
    FINALIZED=1
    local end_ts end_epoch f lines bytes snaps sha
    end_ts=$(host_ts)
    end_epoch=$(date +%s)
    {
        printf '\n# --- final ---\n'
        printf 'end_host_time=%s\n' "$end_ts"
        printf 'end_epoch=%s\n' "$end_epoch"
        printf 'elapsed_s=%s\n' "$((end_epoch - START_EPOCH))"
        printf 'end_reason=%s\n' "$END_REASON"
        for f in userspace.log event-recorder.log firmware-trace.log sampler.log sampler-pages.log kernel.log collector.log; do
            [ -f "$CAPTURE_DIR/$f" ] || continue
            lines=$(wc -l < "$CAPTURE_DIR/$f")
            bytes=$(wc -c < "$CAPTURE_DIR/$f")
            snaps=$(grep -c '^### SNAP ' "$CAPTURE_DIR/$f" 2>/dev/null || true)
            sha=$(sha256sum "$CAPTURE_DIR/$f" | cut -d' ' -f1)
            printf 'log_%s lines=%s bytes=%s snapshots=%s sha256=%s\n' \
                "$f" "$lines" "$bytes" "${snaps:-0}" "$sha"
        done
    } >> "$METADATA"
    clog "finalized: end_reason=$END_REASON"
}

# ---- signal handling --------------------------------------------------------
on_signal() {
    ABORT=1
}
trap on_signal INT TERM

# ---- main -------------------------------------------------------------------
if [ "$SSH_OK" -ne 1 ]; then
    finalize
    printf 'round97-collector: phone unreachable; see %s\n' "$CAPTURE_DIR" >&2
    exit 2
fi

start_kernel_log
snapshot_loop &
SNAP_PID=$!
clog "snapshot loop started pid=$SNAP_PID interval=${POLL}s"

RUN_EPOCH=$(date +%s)
DEADLINE=$((RUN_EPOCH + DURATION))

if [ "$DRY_RUN" -eq 1 ]; then
    clog "dry-run: no GPU workload; snapshotting for ${DURATION}s"
    printf '### HOST %s dry-run: no test workload started\n' "$(host_ts)" >> "$USERSPACE_LOG"
    while [ "$(date +%s)" -lt "$DEADLINE" ] && [ "$ABORT" -eq 0 ]; do
        sleep 0.2
    done
    if [ "$ABORT" -eq 1 ]; then
        END_REASON="signal"
    else
        END_REASON="dry-run-complete"
    fi
else
    start_test_channel
    TEST_RC=""
    END_REASON=""
    while kill -0 "$TEST_PID" 2>/dev/null; do
        if [ "$ABORT" -eq 1 ]; then
            END_REASON="signal"
            break
        fi
        if [ "$(date +%s)" -ge "$DEADLINE" ]; then
            END_REASON="max-duration"
            break
        fi
        sleep 0.2
    done
    if [ -n "$END_REASON" ]; then
        kill -TERM "$TEST_PID" 2>/dev/null
        wait "$TEST_PID" 2>/dev/null
        TEST_RC=$?
        END_REASON="$END_REASON rc=$TEST_RC"
        remote_kill_test
    else
        wait "$TEST_PID" 2>/dev/null
        TEST_RC=$?
        if [ "$TEST_RC" -eq 255 ]; then
            END_REASON="ssh-loss rc=$TEST_RC"
        else
            END_REASON="test-ended rc=$TEST_RC"
        fi
    fi
    clog "test channel ended: $END_REASON"
fi

# Stop the snapshot loop, then take one final snapshot on the still-running
# phone (never after SSH loss: the phone may have rebooted and the data would
# belong to a different boot).
if [ -n "$SNAP_PID" ] && kill -0 "$SNAP_PID" 2>/dev/null; then
    kill -USR1 "$SNAP_PID" 2>/dev/null
    wait_pid_bounded "$SNAP_PID" $((SSH_HARD_TIMEOUT * 2 + 5))
fi
case "$END_REASON" in
    ssh-loss*|ssh-unreachable*) clog "skipping final snapshot after SSH loss" ;;
    *)
        snapshot_pair
        clog "final snapshot taken"
        dump_sampler_pages
        ;;
esac

if [ -n "$KERNEL_PID" ] && kill -0 "$KERNEL_PID" 2>/dev/null; then
    kill -TERM "$KERNEL_PID" 2>/dev/null
    wait_pid_bounded "$KERNEL_PID" 5
    printf '### HOST %s kernel log channel stopped\n' "$(host_ts)" >> "$KERNEL_LOG_FILE"
    clog "kernel-log channel stopped"
fi

finalize

printf 'round97-collector: capture dir: %s\n' "$CAPTURE_DIR"
printf 'round97-collector: end reason: %s\n' "$END_REASON"
printf 'round97-collector: log lines: userspace=%s event-recorder=%s firmware-trace=%s kernel=%s\n' \
    "$(wc -l < "$USERSPACE_LOG")" "$(wc -l < "$EVENT_LOG")" \
    "$(wc -l < "$FW_LOG")" "$(wc -l < "$KERNEL_LOG_FILE")"

exit 0
