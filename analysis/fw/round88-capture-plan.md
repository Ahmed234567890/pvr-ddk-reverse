# Round 88 - First 3D rendering diagnostic capture: audit and authorization plan

Status: **preparation only**. Nothing was loaded, replaced or rebooted.
No hardware experiment was executed and the working driver was not
modified. The phone was not accessed in this round.

Scope: distinguish the three remaining explanations for the GE8322 3D
failure:
1. PM handshake failure,
2. ISP/PM hardware-context busy or selection failure,
3. incorrect PDS block-type / launch configuration.

---

## Task A - audit of the preserved instrumented kernel module

### A.1 Candidate identity (verified locally, not assumed)

| Item | Value |
|---|---|
| Instrumented candidate | `/home/ahmed/projects/mesa-gpu/candidates/pvrsrvkm-event-recorder-40418926.ko` |
| SHA256 | `404189260ddd84cb0ba01315cc6ea9ee8631360d7e7e6d91bd21ea0a8b55f81f` |
| Identical build output | `kbuild/ddk-out/target_aarch64/kbuild/pvrsrvkm.ko` (same SHA256) |
| Build ID | `6766535b507fba22` |
| Size | 23,575,376 bytes |

Other preserved modules (not to be used for this capture):

| Path | SHA256 | Status |
|---|---|---|
| `candidates/pvrsrvkm-event-recorder-67bd9322.ko` | `67bd9322a15dadd5265976d8d36a82a53a3be6016e564ddb675f7e33adcfff33` | earlier recorder build, superseded by the round-82 hardening |
| `candidates/pvrsrvkm-v2-bridge-bae379fc.ko` | `bae379fcf0d47e562fdbe883c0ba6172580c80fc79c2da041d4f61fcbb5fae6e` | functional v2 bridge, no recorder |
| `pvr-reverse/pvrsrvkm.ko` | `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c` | preserved **vendor original** |

The 67bd9322 build predates `c6dcc76be` (bound clamping + readout acquire
barrier). It must not be deployed for this capture.

### A.2 Source changes and instrumentation hooks

The kernel source of record is the DDK tree
`persist/ddk-1.18-source/ums9230-ddksrc/kernel_modules/kernel5.4/gpu/rogue/driver`,
git HEAD `c6dcc76be`:

- `c64ed9d8d` "gpu: rogue: add bounded scheduling event recorder"
  (+145 lines, `services/server/devices/rogue/rgxfwutils.c`).
- `c6dcc76be` "gpu: rogue: harden the scheduling event recorder"
  (+2/-1 lines, same file): clamps the sample bound to the 32-entry ring
  and adds the acquire barrier in the readout.

The build tree `kbuild/ddk-out/target_aarch64/kbuild` symlinks to this
source tree, so the candidate's source is exactly HEAD plus the
pre-existing build-config edits (`extra_config.mk`, `cc-check.sh`; no
runtime code).

Hooks are exactly three calls in `RGXScheduleCommandAndGetKCCBSlot()`
(`rgxfwutils.c:4587/4596/4602`):

| Event | Position | Fields |
|---|---|---|
| `RGX_EVENT_SCHED_ENTER` | after power-on, before `RGXPreKickCacheCommand` | DM, cmd type, slot=~0, result=OK |
| `RGX_EVENT_SCHED_SLOT` | after `RGXSendCommandAndGetKCCBSlot` | DM, cmd type, KCCB slot, result=OK |
| `RGX_EVENT_SCHED_EXIT` | common exit, before `PVRSRVPowerUnlock` | DM, cmd type, slot=~0, final result |

Each record stores event, DM, command type, KCCB slot, KCCB write/read
offsets, result and `OSClockns64()` timestamp. Readout is the read-only
module parameter `/sys/module/pvrsrvkm/parameters/event_recorder`;
`event_recorder_enable` (default 0) and `event_recorder_max` (default 32)
are writable.

### A.3 Boundedness

- Fixed 32-entry static ring, no allocation.
- `gui32EventRecordSeq >= MIN(gui32EventRecordMax, 32)` stops recording
  and increments an overflow counter; an entry can never be reused while
  a reader may reference it.
- One record per event, no loops in the writer.
- The readout loop runs at most 32 entries and stops at `PAGE_SIZE`.
- Per-entry seqlock (odd while writing), write barriers around the
  payload, acquire barrier before the reader's copy.

### A.4 MMIO safety

No unsafe MMIO. The recorder performs no `OSReadHWReg*`/`OSWriteHWReg*`,
no `ioremap`, no `/dev/mem`, no DMA. It reads only host memory
(`psDevInfo->psKernelCCBCtl->ui32WriteOffset/ui32ReadOffset`) and the CPU
timestamp counter (`OSClockns64`). The readout touches no GPU state.

### A.5 Power / register locking context

All three sample points are inside the `PVRSRVPowerLock()` window, so the
writer is single. The recorder takes no lock itself, logs nothing and
allocates nothing. The only in-path costs are a timestamp read, a few
word copies and memory barriers. The readout (`RGXEventRecordShow`) runs
from a sysfs read in process context and never takes the power lock or
touches the GPU.

### A.6 Kernel version, vermagic, symbol CRC, build provenance

| Item | Value |
|---|---|
| Kernel release | `4.14.199-27418755-abA032FXXS9CZA2` |
| vermagic | `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64` |
| `CONFIG_MODVERSIONS` | y (CRCs enforced) |
| `CONFIG_MODULE_SIG` | not set (unsigned module can load) |
| Imported symbols | 264, all CRCs identical to the vendor module |
| Vendor-only imports | `find_pid_ns`, `init_pid_ns`, `put_pid` (3); documented in round 36; the vendor's `pvr_gpuwork.c` path is not linked here |
| `module_layout` CRC | `0xf5c5761e` |
| Compiler | Android clang 11.0.1 (r383902), `ld.lld` |
| Kernel headers | recovered SM-A032F 4.14.199 source tree |
| DDK | 1.18@6267915, `PVR_SYSTEM=rgx_sprd`, sharkl3 Android config |

The 3 missing imports do not prevent loading (they are only needed by the
vendor's extra code path), but they are a real build divergence and are
recorded here rather than hand-waved.

### A.7 Original vendor module

- Locally preserved: `pvr-reverse/pvrsrvkm.ko`, SHA256
  `6843bf0e...486d2c`, matching the documented original.
- Phone copy: **not verified in this round** (no phone access). The
  device copy is
  `/lib/modules/4.14.199-27418755-abA032FXXS9CZA2/extra/android/pvrsrvkm.ko`
  and must be hashed before and after the experiment (Task C).

### A.8 Recovery after GPU hang / watchdog reset

The module is only ever swapped by file replacement before a cold boot.
It is never `rmmod`ed.

- **Hang with the system alive (SSH reachable):** collect the traces,
  then `poweroff`, restore the module file, cold boot.
- **Watchdog reset (phone comes back in Android or recovery):**
  `adb reboot recovery`, mount the Debian rootfs / SD card, restore
  `pvrsrvkm.ko` from `/root/pvrsrvkm.ko.orig` (or the host copy), verify
  the hash, cold boot.
- **Boot loop (candidate loads and wedges before SSH):** power off,
  remove the SD card, restore the module from the host copy
  `pvr-reverse/pvrsrvkm.ko`, verify `6843bf0e...`, reinsert, cold boot.
- **Failed probe but bootable:** GPU unavailable, SSH over USB works;
  restore and reboot.

Rollback always ends with a hash verification of the restored file.

---

## Task B - minimal capture design

### B.1 What is observable, and what is not

| Requested observation | Observable? | Mechanism |
|---|---|---|
| 1. `FUN_c0012d7c` return at `c000e668` | **No** - firmware register, not host-visible | Proxies: FW trace PM assert `"Unable to choose PM HW context"`; HWRTDATA `submitted/executed` busy record; HWRTDATA `eState` in `debug_dump` |
| 2. ISP_RENDER at FW 3D handler entry and exit | **Partially** - entry/exit of the FW handler are not host-visible | The existing HWR/debug dump logs `ISP_RENDER` (and `ISP_CTL`, `ISP_STATUS`) at lockup (`rgxdebug.c:5139/5151`), i.e. after the handler. A pre-kick read would be MMIO in the scheduling path and is excluded. |
| 3. PDS block type of the submitted 3D command | **Yes** - from the UM stream | `event_pixel_pds_info` is parsed in `pvr_arch_srv_job_render.c:873`; block type = bits 29..31. Recover it from the `PVR_DUMP_STREAM` VDM dump (offline decode with the csbgen XML) or a one-line print in a test ICD build. The kernel KCCB kick data does not carry the regs, so the recorder cannot capture them safely. |
| 4. USC slot allocation and ISP phase counters | **Yes** - existing HWR/FW trace | `USC slots used by DM3`, `PERF_3D_PHASE/CYCLE`, `ISP_PDS_CHECKSUM`/`PBE_CHECKSUM` in the debug dump; `USC slots ... used by DM3` in the FW trace |

No new kernel instrumentation is required for the minimal capture. The
existing recorder covers host scheduling; the existing HWR dump and FW
trace cover the firmware/ISP side.

### B.2 Capture procedure (one triangle)

Preflight on the phone: confirm the ICD json and triangle binary paths
(the documented runner is `/opt/vk-a64/ta-exp.sh`; paths may have moved),
and confirm the PM log group is enabled under `/proc/pvr/gpu00/apphint/`.

1. Arm the recorder (after boot, before the run):
   `echo 32 > /sys/module/pvrsrvkm/parameters/event_recorder_max`
   `echo 1 > /sys/module/pvrsrvkm/parameters/event_recorder_enable`
2. Run exactly one triangle with the native ICD, with
   `PVR_DUMP_STREAM=1` (captures the VDM stream for the PDS decode).
3. After `vkWaitForFences` returns or times out, collect, in order:
   - `cat /sys/module/pvrsrvkm/parameters/event_recorder`
   - `cat /proc/pvr/gpu00/firmware_trace`
   - `timeout 5 cat /proc/pvr/gpu00/debug_dump` (never on a fresh boot)
   - `dmesg`
4. Disarm (`echo 0 > .../event_recorder_enable`) and power off.

### B.3 How each observation discriminates

| Observation | Hypothesis 1 (PM handshake) | Hypothesis 2 (ISP/PM context busy) | Hypothesis 3 (PDS/launch) |
|---|---|---|---|
| PM assert / HWRTDATA busy | **positive** | possible | negative |
| ISP_RENDER at lockup | MODE=0 | MODE=0 or MODE=3 with no progress | MODE=3 |
| PERF_3D_PHASE | 0 | 0 | >0 (ISP accepted the launch) |
| PDS checksums (0x5038/0x5040) | 0 | 0 | nonzero if PDS fetched; 0 if launch rejected |
| USC slots used by DM3 | 0 | 0 | 0 even when phase moved |
| `event_pixel_pds_info` block type | any | any | **0** (invalid) vs the TA's PDS_STATE_UPDATE=1 |

Decision rule: if the PM assert or the HWRTDATA busy record is present,
hypothesis 1 is the leading explanation. Otherwise, MODE=3 + a moving 3D
phase counter points past the ISP start gate (hypothesis 3 if the PDS
block type is invalid or the PDS checksums stay zero). MODE=0 with no PM
message points at hypothesis 2 (context selection) and needs the
`eState`/selector evidence.

These are discriminators, not proof; each conclusion will state which
observation supports it.

---

## Task C - authorization-ready experiment plan

Nothing in this section is executed in this round.

### C.1 Files that change

- **Minimal plan: none.** Deploy the already-built candidate
  `40418926` as-is; no kernel or Mesa rebuild.
- Optional (only if the stream dump cannot be decoded): one debug print
  in a **test** ICD build at
  `mesa/src/imagination/vulkan/winsys/pvrsrvkm/pvr_arch_srv_job_render.c`
  after `regs->event_pixel_pds_info = *stream_ptr;`. This is not the
  working driver and is not required by the minimal plan.

### C.2 Build commands

None for the minimal plan. The candidate is already built
(`kbuild/ddk-out/target_aarch64/kbuild/pvrsrvkm.ko`, SHA256
`40418926...`). If a rebuild ever becomes necessary, it must be done with
the recovered kernel tree and clang r383902 exactly as in round 36, and
the new hash re-audited before deployment.

### C.3 Deployment procedure (cold-boot swap, no rmmod)

On the host:

```
KO=/home/ahmed/projects/mesa-gpu/candidates/pvrsrvkm-event-recorder-40418926.ko
sha256sum $KO                     # must print 40418926...
scp $KO root@$PHONE:/root/pvrsrvkm.ko.new
scp /home/ahmed/projects/mesa-gpu/pvr-reverse/pvrsrvkm.ko \
    root@$PHONE:/root/pvrsrvkm.ko.vendor-host
```

On the phone:

```
MOD=/lib/modules/4.14.199-27418755-abA032FXXS9CZA2/extra/android/pvrsrvkm.ko
sha256sum $MOD /root/pvrsrvkm.ko.orig /root/pvrsrvkm.ko.new
# require: $MOD and .orig = 6843bf0e...  and .new = 40418926...
[ -f /root/pvrsrvkm.ko.orig ] || cp -a $MOD /root/pvrsrvkm.ko.orig
cp /root/pvrsrvkm.ko.new $MOD
sha256sum $MOD                    # must now be 40418926...
sync
poweroff
```

Then a cold boot (user action). After boot:

```
sha256sum $MOD
cat /sys/module/pvrsrvkm/parameters/event_recorder   # exists only in our build
lsmod | grep pvrsrvkm
dmesg | grep -i pvrsrvkm | head -40
```

The presence of the `event_recorder` parameter proves the instrumented
module is the loaded one.

### C.4 Hash verification before and after

- Before swap: device `$MOD` and `/root/pvrsrvkm.ko.orig` both
  `6843bf0e...`; host copy `pvr-reverse/pvrsrvkm.ko` `6843bf0e...`.
- Candidate: `40418926...` on host, after `scp`, and after the swap.
- After the experiment: restore `/root/pvrsrvkm.ko.orig` to `$MOD` and
  verify `6843bf0e...` again before the next cold boot.

### C.5 Recovery and rollback

```
# with the system alive, before reboot:
cp -a /root/pvrsrvkm.ko.orig $MOD
sha256sum $MOD                    # 6843bf0e...
sync
poweroff                          # cold boot restores the vendor driver
```

If SSH is gone: watchdog reset -> recovery/SD-card restore as in A.8.
`rmmod` is never used. `insmod` of the candidate is never used; the module
is loaded at boot from `$MOD`.

### C.6 Expected capture signatures

Valid capture:

- Recorder: `ENTER/SLOT/EXIT` for the TA, the 3D and the TQ-3D kicks,
  `res=0`, monotonic timestamps, no `overflow`.
- FW trace: `Kick TA`, `TA finished`, `MLIST0 OK`, `Kick 3D`.
- HWR: DM3 lockup record with phase count and USC slots.

Hypothesis signatures:

- **1 (PM handshake):** FW trace `"Unable to choose PM HW context"`,
  and/or `HWRTData ... HW Context is busy: submitted = N, executed = 0`;
  ISP_RENDER MODE=0 at lockup.
- **2 (ISP/PM context busy):** no PM assert; ISP_RENDER MODE=0 (never
  started) or MODE=3 with PERF_3D_PHASE not moving; USC slots 0.
- **3 (PDS/launch):** ISP_RENDER MODE=3, PERF_3D_PHASE moves, USC slots
  still 0, PDS checksums 0, and the submitted `event_pixel_pds_info`
  block type is 0 (no PDS_STATE_UPDATE).

A run that completes 3D (`3D finished`, non-black readback) would falsify
all three and is the desired outcome.

### C.7 Abort conditions

Abort before the swap if any hash is not the expected one, if
`/root/pvrsrvkm.ko.orig` is missing and cannot be created, or if the host
copy of the vendor module is absent.

Abort the capture (disarm, restore, power off) if:

- the `event_recorder` parameter is absent after boot (wrong module),
- dmesg shows an oops, BUG, panic, or an MMU fault unrelated to the known
  3D hang,
- the GPU hang does not recover through the normal HWR path,
- the recorder reports overflow or more than 32 events,
- the phone is not reachable over SSH after boot,
- any command would require `rmmod` or writing to the running vendor
  module.

### C.8 Authorization checklist

- [ ] User explicitly authorizes the cold-boot module swap.
- [ ] Vendor module and `/root/pvrsrvkm.ko.orig` verified `6843bf0e...`.
- [ ] Host copy of the vendor module present and verified.
- [ ] Candidate `40418926...` re-verified.
- [ ] One triangle only; no other workload.
- [ ] Traces collected before any reboot.
- [ ] Module restored and hash-verified afterwards.
