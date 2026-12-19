# Round 98 - vendor-module discriminator: the kernel module is exonerated; ISP start still unexplained

Status: no verified fix yet. One major result: the same Mesa triangle fails
**identically on the vendor kernel module**, so the failure is not in the
rebuilt kernel module. Two further trace experiments did not reveal where the
firmware stalls.

## 1. State at start

- Phone in Debian, vendor `pvrsrvkm` loaded (`6843bf0e...`).
- Mesa ICD `82a13d65...` at `/opt/vk-a64/`, instrumented `vk-triangle-diag`
  at `/root/r92-parent/`.
- Readback has never been non-black in any round; the 3D job always stalls
  before the ISP starts and HWR recovers it.

## 2. Experiment 1 - same Mesa ICD on the vendor kernel module

Procedure: recreate the tmpfs DRM nodes (`/dev/dri/card1`, `renderD128`,
`/dev/pvr_sync`) from sysfs as `pvr-mknod.sh` does, then run the same
`vk-triangle-diag` with the same Mesa ICD, `PVR_DUMP_STREAM=1`, no
`PVR_3D_RAW`/`PVR_ZERO_3D_REGS`, under `round97-collector.sh`
(capture `analysis/round98/vendor-module/`).

Result: **identical failure**.

- `pixels: nonblack=0 red=0 green=0 blue=0 white=0 of 4096`, NO TRIANGLE.
- FW trace: `Kick 3D: FWCtx 0xc0038568 @ 392, ... CSW resume:0`; DM3 lockup;
  HWR reset and recovery; then `Kick 3D TQ: FWCtx 0xc00380c0 @ 0,
  CSW resume:0`; second DM3 lockup and HWR recovery.
- Kernel HWR dump: `Recovery 1: PID = 10931 / vk-triangle-dia, ... Guilty
  Lockup`, `Number of HWR: ... 3D(1/1+0) ...` (then a second recovery).

Interpretation: the rebuilt kernel module (heaps, bridge table, config,
customisations, sampler) is **not** the cause. The failure is in the Mesa
userspace stream / DDK firmware interaction, and it is fully reproducible
with the vendor's own kernel driver.

## 3. Experiment 2 - more firmware trace groups at runtime

Method: `/proc/pvr/gpu00/apphint/EnableLogGroup` is runtime-writable; its
setter goes through `RGXFWTraceSetFilter` ->
`PVRSRVRGXFWDebugSetFWLogKM`, which updates the FW log type under the power
lock. The driver always ORs in main/pm/hwr/pow/cleanup, so writing a group
name adds it. Two runs were captured on the vendor module:

1. `main,csw,hwr,pm` (`analysis/round98/csw-trace/`) - to expose any
   context-switch trace in the 3D handler.
2. every group (`main,mts,cleanup,csw,bif,pm,rtd,spm,pow,hwr,hwp,rpm,dma,misc,debug`,
   `analysis/round98/all-groups-trace/`) - to expose any trace at all.

Result:

- `csw` produced **no** `T0-CSW>` lines at all, and no ISP/context-restore
  lines. The ISP restore function `FUN_c000e418` contains trace calls gated
  on a global trace bit (disassembly c000e41a..c000e4ce: `lw -0x1540($gp)`,
  `andi 0x10`, trace call to 0x22b0 with line 0x70033028). None appeared,
  which is consistent with the restore never executing - but the gating bit's
  exact meaning is not proven, so this is suggestive, not conclusive.
- The all-groups run added MTS, MISC, RTD and BIF lines but nothing between
  the 3D kick and the HWR declaration that explains the stall. The FW is
  silent for ~30 ms while the DM makes no progress.
- BIF traces show the pixel memory context activated
  (`Activate MemCtx=0xc0038040 DM=3`, PC address `0xeb5e2000`) and **no MMU
  fault**; the kernel dump shows all `BIF_FAULT_*` statuses zero,
  `BIF0 - OK`. The memory path is healthy.

## 4. What is established now

- Kernel side innocent (vendor module reproduces).
- Memory/BIF path healthy; no page fault.
- ISP never executes: phase 0, USC slots 0, ISP signature registers stale,
  HWR "Full Signature Check" fails.
- The 3D handler stalls silently after the kick print, before any traceable
  ISP activity.
- `CSW resume:0` at every 3D/TQ_3D kick in every run.

## 5. Remaining narrow options

1. **Vendor userspace reference**: run the vendor Vulkan ICD (32-bit, via the
   existing libhybris bridge) against the vendor module, capture a working FW
   trace, and diff it with the failing one. The bridge needs the Android
   vendor partition read-only (`/dev/mmcblk0p49`), which the project rule
   currently forbids from Debian; it would need explicit permission.
2. **Deep static analysis** of `FUN_c000e5a8` with the exact captured stream
   values, following every branch to find the first unmet prerequisite.
3. **Faster/deeper sampler** (Round 97 recommendation): can show the FWCC
   value around the reset, but the decisive store/clear window is only tens
   of microseconds wide.

No files were changed on the phone in this round beyond recreating tmpfs
device nodes and the runtime trace-group setting (now reset to the boot
default `main,cleanup,pm,pow,hwr`). The vendor module remains loaded
(`6843bf0e...`, `pvrsrvkm 1261568`).

## 6. Evidence

- `analysis/round98/vendor-module/` (FW trace, userspace, collector, metadata)
- `analysis/round98/csw-trace/`
- `analysis/round98/all-groups-trace/`
