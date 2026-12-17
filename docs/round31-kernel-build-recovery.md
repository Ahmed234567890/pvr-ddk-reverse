# Round 31 - pvrsrvkm build provenance and safe ISP observation

## 1. Original kernel / module identification

- Kernel: `4.14.199-27418755-abA032FXXS9CZA2` (vendor Unisoc, aarch64).
- Module: `pvrsrvkm`, DDK 1.18@6267915,
  `/lib/modules/<release>/extra/android/pvrsrvkm.ko`
  - vermagic: `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`
  - `CONFIG_MODVERSIONS=y`, `CONFIG_MODULE_SIG` is not set
  - depends: none (no other modules required)
  - original sha256: `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`

## 2. Module version information

`__versions` section: 0x42c0 bytes = 267 entries of
`struct modversion_info` (8-byte CRC + 56-byte name). The structure was
verified by parsing: every entry has a printable name, e.g.
`module_layout 0xf5c5761e`, `clk_disable 0xb6e6d99d`, `up 0x77384b32`.
All 267 are imports from vmlinux (the module has no module dependencies).

The module also exports symbols (`__ksymtab`,
`__ksymtab_strings`, e.g. `RGXHWPerfConnect`), but no other module imports
them.

## 3. Module.symvers recovery feasibility

- No `Module.symvers`, `vmlinux` or matching `System.map` exists on the
  phone (only System.map files for unrelated Debian kernels) or in the
  preserved project artifacts.
- A synthetic `Module.symvers` can be generated from `__versions`:
  `0x<crc>\t<name>\tvmlinux\tEXPORT_SYMBOL` for each of the 267 entries.
  This is exactly the metadata MODPOST consumes to emit matching CRC
  entries for the imports of the new module, and it covers
  `module_layout` (checked at load time).
- Limitation: it only covers symbols the ORIGINAL module imports. Any new
  import added by instrumentation would have no CRC and the module would
  fail to load (modversions). Instrumentation must therefore avoid new
  kernel symbol imports, or their CRCs must be obtained from the vendor
  kernel. The reconstruction cannot reproduce the complete original
  export metadata (the CRCs of symbols exported BY pvrsrvkm), but nothing
  depends on them.
- The reconstruction has not been validated against a real build yet - it
  is feasible in principle, not proven.

## 4. Build configuration recovery

| Item | Status |
|---|---|
| Kernel `.config` | recoverable: `/proc/config.gz` |
| Generated headers | available: kheaders (`include/generated/autoconf.h`, `utsrelease.h`) |
| Include tree | available: kheaders (arch + include) |
| kbuild scripts (`scripts/`, top `Makefile`) | **missing**: kheaders carries no scripts and no Makefile; the preserved vendor source checkout is sparse (top-level Makefile only, no `scripts/`, no `arch/`) |
| Vendor DDK build configuration (`PVR_SYSTEM`, `SUPPORT_*`, feature set) | **missing** |
| Toolchain | phone has gcc 14.2.0; the kernel was built with an Android NDK-era clang/gcc |

ABI-critical differences: modversions CRCs (handled by section 3), the
kernel config (recoverable), and the DDK feature/SUPPORT configuration,
which changes FW interface structure layouts - a mismatch is a real crash
risk.

## 5. GCC compatibility assessment

Not proven. GCC 14 against 4.14 kernel headers/module sources frequently
fails on removed language defaults and warnings-as-errors. A build attempt
is required before claiming compatibility; it has not been made because the
kbuild scripts are missing (section 4).

## 6. Existing diagnostic interfaces (usable without a rebuild)

- `/proc/pvr/gpu00/debug_log` (dmesg-style), `firmware_trace`,
  `debug_dump`, `devicemem_history`, `firmware_mappings`,
  `power_timing_stats`, `apphint/*`.
- `debug_dump` reads RGX registers **only when the device is powered**, and
  `RGXDebugRequestProcess()` acquires `PVRSRVPowerLock()` before reading.
  Reading it during an active hang has hung the driver twice
  (rounds 30), so it is not a safe in-window sampler.
- tracefs tracepoints registered by pvrsrvkm (safe, no MMIO):
  `rogue/*`: create_fw_context, job_enqueue, sched_switch,
  firmware_activity, fence_check, fence_update, ufo_check_fail/success,
  ufo_pr_check_fail/success, ufo_update, events_lost;
  `pvr_fence/*`: create, enable_signaling, signal_fence, release,
  context_create/destroy, foreign_*.

### Captured tracepoint run (safe, clean boot)

`persist/logs/phone/round31/exp-tracepoints`:

- Contexts created: TQ_3D, CDM x2, 3D, TA.
- Fences for GEOM and FRAG created; `rogue_fence_check/update` for TA and
  3D commands with sync value 0x519.
- GEOM fence signalled ~2 ms after submit; **FRAG fence signalled ~155 ms
  after submit from kworker (recovery path)** - the app fence is released
  by the watchdog recovery, confirming no normal 3D completion.
- No `rogue_ufo_pr_check_fail` events are emitted; those tracepoints cover
  the host's own UFO checks, not the firmware's PR check.

This gives timing and fence lifecycle but NOT ISP state.

## 7. Required instrumentation design (for a future module build)

A driver-side sampler is required, for example in `RGXKickTA3DKM` after the
KCCB submission (or a short delayed work), which:
1. takes `PVRSRVPowerLock()`,
2. reads ISP_RENDER (0xf08), ISP_CTL (0xf38), ISP_STATUS (0x1038),
   ISP_PDS_CHECKSUM (0x5038), ISP_TPF_CHECKSUM (0x5040), PBE_CHECKSUM
   (0x5058), PDS_DOUTM_STM_SIGNATURE (0x5060) and VDM_CONTEXT_STORE_STATUS
   (0x430) with `OSReadHWReg32()`,
3. records them once in a ring buffer exposed through `debug_dump`,
4. releases the lock.

0xf48 may be read the same way (unknown name, known offset); 0x618 stays
excluded.

## 8. Deployment feasibility and rollback

Rollback procedure is ready (keep the original module file with its
recorded sha256, swap on the SD card, cold boot; never `rmmod`; SSH runs
over USB so a failed GPU probe does not lock us out). Deployment is
**not feasible yet** because the module cannot be rebuilt: the kbuild
scripts, the kernel arch glue and the vendor DDK build configuration are
missing.

## 9. Exact next experiment

Obtain a complete vendor kernel source tree matching
`4.14.199-27418755-abA032FXXS9CZA2` (or its `scripts/` + `arch/arm64`),
combine it with kheaders + `/proc/config.gz`, generate the synthetic
`Module.symvers` from `__versions`, and attempt an unmodified pvrsrvkm
build first. Only if that produces a loadable module should the ISP
sampler be added.
