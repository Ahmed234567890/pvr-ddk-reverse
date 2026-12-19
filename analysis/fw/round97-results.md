# Round 97 - pre-HWR shared-memory sampler implemented, run, and the resume gate remains unobserved (inconclusive)

Status: **inconclusive** for the FRAG 3D resume gate. The optional
shared-memory sampler was implemented, audited, built, and enabled for the
controlled triangle workload. The workload completed (HWR recovered the
fence, `nonblack=0`), the sampler ran, but the decisive FWCC flag window was
never sampled, and the phone hit the known pre-existing watchdog
`regmap_read` NULL-deref panic before any ring readback. After the first run
the user explicitly authorized one improved repeat; the improved capture
recovered 145 consecutive pre-lockup samples (all 3D `ui32FWComCtxFlags` = 0)
but still not the ~50 us post-reset window. No further GPU workload was run.

## 1. Verified heads at round start

| Tree | Head |
|---|---|
| `pvr-ddk-reverse` (this repo, origin `Ahmed234567890/pvr-ddk-reverse`) | `master 62e8c124ef9a6b534f7879b55cd2853ebed3cb9f` |
| Mesa fork `Ahmed234567890/mesa-pvr-ge8322` | `ge8322-bringup 3ce91f4c9d3f46a5136295b0189533a6bd05428b` (unchanged this round) |
| DDK source (no user-owned remote; not pushed) | `34f06da3c` + local sampler changes |
| Phone | vendor module `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`, candidate `d9f855e2...` present, ICD `82a13d65...` |

## 2. Changed files

- DDK (`persist/ddk-1.18-source/ums9230-ddksrc/.../driver`):
  - `services/server/devices/rogue/rgxfwutils.c` (+811): sampler,
    `ui32FWCommonContextOffset` in `RGX_SERVER_COMMON_CONTEXT`.
  - `services/server/devices/rogue/rgxfwutils.h` (+9): start/stop API.
  - `services/server/devices/rogue/rgxinit.c` (+5): stop first in `DevDeInitRGX`.
  - `services/server/devices/rogue/rgxsrvinit.c` (+5): start at end of `RGXInit`.
  - Full diff: `analysis/round97/implementation.patch`.
- This repo: `analysis/round97/round97-collector.sh`, `run97.sh`, `run97b.sh`,
  `r97dumper.sh`, `build-and-audit.txt`, `implementation.patch`, the run
  evidence under `analysis/round97/run1` and `run3`, and this report.

## 3. Design

Bounded, read-only, shared-memory-only sampler in `rgxfwutils.c`:

- kthread created at the end of a successful `RGXInit`, stopped as the first
  action in `DevDeInitRGX`; inert (`smem_sampler_enable=0`) by default. The
  enable parameter is runtime-writable (0644) so the experiment does not
  depend on boot-time module options.
- Every `smem_sampler_interval_us` (default 500, clamped 100..10000) while
  `PVRSRVIsDevicePowered()`: reads `RGXFWIF_SYSDATA.ui32HWRStateFlags`@0xDE8,
  `aui32HWRRecoveryFlags[9]`@0xDEC, `RGXFWIF_HWRINFOBUF` header and the most
  recent `RGX_HWRINFO` slot, KCCB write/read offsets, and walks
  `sCommonCtxtListHead` under `down_read_trylock(hCommonCtxtListLock)`.
- Only `REQ_TYPE_3D` contexts are captured. Per context, while the list read
  lock is held: map the FWCC memdesc, bounds-check with `DevmemGetSize`, read
  `ui32FWComCtxFlags`@0x1c, `ui32ServerCommonContextID`@0x8c, `ui32PID`@0x90,
  release; then map the 3D context-state memdesc, read the 3 header words and
  up to 16 ISP words (runtime N from the same feature logic as
  `_Create3DContext`, 7 on this GPU), release.
- Fixed 32-entry BSS ring with a per-entry seqlock; 2 entries per readout
  page, 16 pages. The ring freezes on the first sample whose HWR state
  contains `RESET_IN_PROGRESS|GENERAL_LOCKUP|FW_FAULT|RESTART_REQUESTED`
  (0xCA); the triggering sample is published first.
- Readout: `smem_sampler` (0444 getter, bounded to PAGE_SIZE, `SMPHDR` +
  `SMPSUM` + `SMPE` lines), page selected by `smem_sampler_page` (0644).
- No MMIO, no power lock, no register/reset/clock change, no FW-memory
  write, no `debug_dump`, no allocation or logging in the loop, no retained
  CPU mappings.

## 4. Worker findings

Three workers were launched in parallel (A implementation, B memory/concurrency
audit, C recorder/collector). All three aborted with the provider free-usage
limit before reporting:
A `ses_d70cb193effeTrKozo11IBt3cj`, B `ses_d70cb193effd5FlyWHuW18aLKI`,
C `ses_d70cb193dffegPmeGKVvT5QHdk`.
Worker A had written a complete first version of the sampler into the DDK tree
before being cut off; it left no report. Workers B and C produced nothing.
The parent therefore performed the implementation review, the memory/concurrency
audit and the collector integration itself (a deviation from the planned
three-worker workflow, caused by the provider limit).

## 5. Parent audit

Full checklist: `analysis/round97/build-and-audit.txt`. Summary:

- Offsets pinned by compiled `static_assert`s (FWCC 0x1c/0x8c/0x90) and pahole.
- `ui32FWCommonContextOffset` set on both allocation paths before list add.
- Only 3D contexts captured; every read bounds-checked with `DevmemGetSize`.
- CPU mappings released on every path.
- Lock lifetime: `FWCommonContextFree` removes the node under the write lock
  and only then frees the memdescs, so the read lock across map/read/release
  prevents UAF; no reverse lock order exists; the HWR worker never takes this
  lock; `down_read_trylock` skips on contention.
- Start/stop ordering in `RGXInit`/`DevDeInitRGX` proven.
- Ring/readout: single writer, seqlock, bounded retries, freeze never
  overwritten, getter bounded to one page and NUL-terminated.
- No-MMIO: source grep of the added lines and per-function disassembly call
  targets (`RGXSmemSamplerStart`: kthread_create_on_node/memset/
  PVRSRVDebugPrintf/wake_up_process; `RGXSmemSamplerStop`: kthread_stop/memset;
  `_RGXSmemSamplerThread`: DevmemAcquireCpuVirtAddr/DevmemGetSize/
  DevmemReleaseCpuVirtAddr/down_read_trylock/kthread_should_stop/OSClockns64/
  OSWriteMemoryBarrier/PVRSRVIsDevicePowered/__stack_chk_fail/up_read/
  usleep_range; `RGXSmemSamplerShow`: memset/OSSNPrintf/__stack_chk_fail).
- Parent fixes over Worker A's version: bounded most-recent `RGX_HWRINFO` slot
  selection for `ui32WriteIndex <= RGXFWIF_HWINFO_MAX_FIRST`, `WRITE_ONCE` on
  the seqlock sequence stores, `READ_ONCE` on the interval, and a runtime
  writable enable with an always-present inert thread.

An earlier linked candidate (`8bba0fca...`) was rejected after boot: the hooks
in `rgxinit.o`/`rgxsrvinit.o` were missing because those objects were stale.
Both were recompiled with their exact `.cmd` flags and the module relinked.

## 6. Build results

Exact phone kernel config and toolchain (clang-r383902, ld.lld, gcc-4.9
cross), compiled from the per-object `.cmd` commands. Clean with `-Werror`.
modpost regenerated `pvrsrvkm.mod.c`; the only changes are three new import
CRCs (`down_read_trylock 0xf8a3d490`, `usleep_range 0x12a38747`,
`kthread_should_stop 0xb3f7646e`), all exported by the phone kernel. The final
`.ko` link is deterministic (relink reproduced the hash). Vermagic matches the
vendor module. Detailed command/result record: `analysis/round97/build-and-audit.txt`.

## 7. Candidate

`candidates/pvrsrvkm-smem-sampler-6d13bf90.ko`
SHA256 `6d13bf905132ce8e37f36534e110e854824c56615a7d7b801b83cebe62cfff46`
(23634952 bytes). Rejected intermediate: `8bba0fca...`. The previously
audited candidate `d9f855e2...` and the vendor module `6843bf0e...` were not
modified.

## 8. Hardware procedure

1. Cold-boot file swap: `/root/pvrsrvkm.ko.new` ->
   `/lib/modules/4.14.199-27418755-abA032FXXS9CZA2/extra/android/pvrsrvkm.ko`,
   hashes verified, `sync`, `poweroff`, cold boot by the user into Debian.
2. Vendor module preserved at `/root/pvrsrvkm.ko.orig` (`6843bf0e...`).
3. Run 1 (`round97-capture-run`): first attempt failed before any GPU work
   because the pvrsrvkm DRM nodes (`/dev/dri/card1`, `renderD128`,
   `/dev/pvr_sync`) were missing in that boot; `vkEnumeratePhysicalDevices`
   returned `VK_ERROR_INITIALIZATION_FAILED`. The nodes were recreated from
   sysfs exactly as `pvr-mknod.sh` does, and the run was repeated.
   Sampler and recorder enabled at runtime; one triangle diagnostic
   (`vk-triangle-diag`, Mesa ICD `82a13d65...`), `PVR_DUMP_STREAM=1`,
   `PVR_3D_RAW`/`PVR_ZERO_3D_REGS` unset, no `debug_dump`, captured with
   `round97-collector.sh`. The phone panicked after the workload.
4. After the panic, `adb reboot recovery` was used to return to Debian. The
   user then explicitly authorized one improved repeat (see section 13).
5. Run 2 (`round97-capture-run2`) did no GPU work: the reboot had again removed
   the tmpfs DRI nodes; they were recreated and the run repeated.
6. Run 3 (`round97-capture-run3`): same workload, sampler interval 1000 us, and
   a phone-side dumper (`r97dumper.sh`) streaming every full 16-page ring state
   over a dedicated SSH channel to the host, so a panic cannot destroy it. The
   phone panicked again after the workload; the stream was already on the host.

Throughout: no `debug_dump`, no MMIO, no power/clock/reset change, no FW memory
write.

## 9. Raw results

- Vulkan (run 1 and run 3): instance/device created; submit ok; fence waited
  ~176-195 ms and recovered; readback `nonblack=0 red=0 green=0 blue=0 white=0
  of 4096`, center pixel 0 0 0 0, **NO TRIANGLE**.
- Sampler run 1: `started=1`, final header `seq=319 count=32 frozen=0
  freeze_reason=0x00000000 skipped=2669 ctx_overflow=0` - it ran but never
  froze. Page 0 snapshots contain only the two oldest ring slots.
- Sampler run 3 (stream): 17 full-ring dumps = **145 unique consecutive
  samples**, `t=451492219431..451683559507` ns (191 ms), every sample with
  `nctx=1`, `c0={id:4 fw:0xc0038568 pid:2596}` and
  **`fl:0x00000000` in all 428 context reads**. HWR state values observed:
  `0x00000011` (HARDWARE_OK|DM_RUNNING_OK), `0x00000021`
  (HARDWARE_OK|DM_STALLING), `0x00000001` (HARDWARE_OK). No 0x2, 0x8, 0x40 or
  0x80 was ever sampled. Two `RGX_HWRINFO` records were observed appearing
  (hidx 0 then 1), i.e. both HWRs happened inside/after the sampled window.
- Firmware trace (run 3): `Kick 3D: FWCtx 0xc0038568 @ 392, Partial render:0,
  CSW resume:0`; DM3 locked up at tick 157581, reset 157674-157739 (HWR
  Counter=0), recovered 157850. `Kick 3D TQ: FWCtx 0xc00380c0 @ 0,
  CSW resume:0`; DM3 locked up at 341562, `Analysis DM3: Lockup FWCtx:
  0xc00380c0`, reset 341642-341697 (HWR Counter=1), recovered 341802.
- Kernel log (run 3): `Recovery 1: PID = 2596 / vk-triangle-dia,
  HWRTData = 0xC0038A80, EventStatus = 0x00000000, Guilty Lockup`,
  `Number of HWR: ... 3D(1/1+0) ...`, post-recovery `RGX FW State: OK
  (HWRState 0x00000001: HWR OK;)`.
- Panic (both runs): `Call trace: regmap_read+0x10/0x74;
  CheckGpuPowClkState+0x94/0x214 [pvrsrvkm]; SysDebugInfo;
  _SysDebugRequestNotify; PVRSRVDebugRequest; DevicesWatchdogThread...` ->
  `Kernel panic - not syncing: Fatal exception`. This is the known
  pre-existing 4.14 bug (uninitialized `gpu_top_state_reg`/`gpu_core_state_reg`/
  `clk_gpu_eb_reg` in the regmap path), not the sampler: no sampler frame
  appears in the trace.

## 10. FWCC values and timestamps

- Run 3: 428 reads of the single 3D context `0xc0038568` (server id 4, PID
  2596), timestamps 451492-451683 ms uptime, `ui32FWComCtxFlags` =
  `0x00000000` in every read - including the `DM_STALLING` phases that
  preceded both HWRs.
- Run 1: one saved sample `t=345634221026 ns`, `hwr=0x21`,
  `c0={id:4 fw:0xc0038568 pid:2534 fl:0x00000000 n:10}`.
- The flags value at the recovery decision was **not captured**: the reset
  itself is ~50 us wide, and the FW may set/clear the low byte around the
  context store and the recovery re-kick. No sample exists inside that
  window.

## 11. Saved 3D context state

Run 1 saved sample: `n=10` words (3 header + 7 ISP words) all
`0x00000000` (`PM_DEALLOCATED_MASK_STATUS`, `PM_PDS_MTILEFREE_STATUS`,
`ui32CtxStateFlags`, 7 ISP store words), i.e. an idle/post-HWR state. The
run 3 stream contains only zero state words as well (all entries
`st:00000000,...`). The post-reset kernel dump shows `ISP_RENDER`, `ISP_CTL`,
`ISP_STATUS` all 0 - post-reset only, not interpretable as the lockup value.

## 12. HWR and trace correlation

- Event recorder DM3 KCCB kicks: `t=345440889604` / `t=345443283181` (run 1)
  and `t=451440...` equivalents (run 3); the 32-entry recorder ring
  overflowed (13 events) in run 1.
- FW CRTimer ticks map 1 us per tick at 256 MHz. Run 3 first reset:
  157674-157739 (65 ticks); second: 341642-341697 (55 ticks), consistent
  with Round 96 (44-59 ticks).
- Sampler timeline (run 3): first HWRINFO record read at `t=451584139084`
  (state 0x1), stall 0x21 from `t=451569` to `t=451582`, second stall 0x21
  from `t=451654` to the end `t=451683`, second HWRINFO record read at
  `t=451669268507`. The ~50 us resets fall between/inside unsampled gaps.
- Run 3 trace `CSW resume:0` at both 3D and TQ_3D kicks: the FW's own kick
  log says the resume flag was clear at kick time (not at recovery).

## 13. Interpretation and unknowns

- The resume-gate question is **not answered**. We know the 3D FWCC flags
  were 0 in every one of 428 reads across 191 ms that included two DM3 stall
  phases leading to HWR, but the flags value used by the recovery path is
  produced/consumed in a ~50 us window around the reset that the 1 ms sampler
  cannot resolve, and the recovery re-kick may clear the low byte.
- The 0xCA freeze mask did not trigger: `RESET_IN_PROGRESS` lasts only the
  reset (~50 us) and `GENERAL_LOCKUP` was never sampled. `DM_STALLING`
  (0x20), which *was* sampled, is not in the mask.
- Even a working freeze would have needed a phone-side dump to survive the
  panic; run 3's streaming dumper solved the persistence problem for the
  samples that existed.
- The TQ_3D context (`0xC00380C0`) was the second lockup; the first was the
  3D context (`0xC0038568`). Both were recovered; `nonblack=0`.
- The kernel panic is a pre-existing watchdog bug unrelated to the sampler,
  but it ends each run and prevents readback.
- Unknowns: whether FWCC low byte was nonzero at either lockup; whether
  `FUN_c0012d7c` returned 0; live ISP state (still unsafe/forbidden).

## 14. No-MMIO confirmation

Confirmed for the new capture path: no `readl`/`writel`/`OSReadHWReg*`/
`pvRegsBaseKM`/`RGX_CR_*`/ISP registers, no `PVRSRVPowerLock`, no register,
power, clock or reset change, no FW-owned memory writes, no `debug_dump`.
Evidence: source grep of the added lines and per-function disassembly call
targets (section 5); the sampler's only hardware-adjacent call is
`PVRSRVIsDevicePowered` (an atomic read of the power state) plus devmem
mapping of already-host-mapped FW memory.

## 15. Vendor restore

Restored and verified: `/lib/modules/4.14.199-27418755-abA032FXXS9CZA2/extra/android/pvrsrvkm.ko`
= `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`
(identical to `/root/pvrsrvkm.ko.orig`), synced, rebooted, and the loaded
module is the vendor one (`pvrsrvkm 1261568`, no `smem_sampler` parameters in
`/sys/module/pvrsrvkm/parameters/`).

## 16. Phone final state

Debian booted with the vendor `pvrsrvkm` module loaded from
`/lib/modules/.../extra/android/pvrsrvkm.ko` (`6843bf0e...`); `/proc/pvr`
present; no sampler/recorder parameters from the Round 97 build. The Mesa ICD
`82a13d65...` remains installed at `/opt/vk-a64/`. No second GPU workload was
run after Run 3.

## 17. Narrow Round 98 recommendation

Re-run the same experiment with a capture that can resolve the reset window:

1. Extend the freeze mask to include `DM_STALLING` (0x20) and freeze on
   `RGXFWIF_HWRINFOBUF.ui32HwrCounter`/`ui32WriteIndex` change, recording the
   trigger source in `freeze_reason`.
2. Sample much faster (e.g. 20-50 us) into a deeper ring (e.g. 512-1024
   entries) so the ~50 us reset/restore window is covered; freeze keeps the
   snapshot stable so it can be dumped slowly afterwards.
3. Keep the streaming phone-side dumper (proven in this round) as the
   persistence mechanism, and keep the no-MMIO constraints.
4. Optionally make the readout page size larger (more entries per page) so a
   full frozen ring can be dumped in far fewer reads.
5. Only with a captured post-store flag value can the gate question be
   answered; a value of 0 across the store window would point at the
   `FUN_c0012d7c` return or ISP programming instead.
