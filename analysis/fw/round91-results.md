# Round 91 - parallel audit, PM Meta heap deployment and the first device-initialized triangle attempt

Facts, deductions and unknowns are kept separate. No claim is made about
rendering: the one triangle run hung the GPU and its logs did not survive
the watchdog reset.

## 1. Worker execution (real subagents)

Four independent workers were launched in parallel and all four returned
reports. Session IDs:

| Worker | Session | Scope | Result |
|---|---|---|---|
| A | `ses_d760863b8ffeVncLNkS5g1O0V6` | heap ABI parity | 24/24 vendor entries match, 0/216 field mismatches; one-row addition sufficient for `RGXCreateHWRTDataSet2`; two vendor-parity gaps found |
| B | `ses_d760863aeffeN7fpHMwGYI6fK7` | Mesa device-creation/HWRT call chain | KM heap addition is the correct minimal fix; no Mesa change needed; next failure predicted to be the known 3D/ISP wedge |
| C | `ses_d760863adffey8suUkF0K4ujpX` | candidate `d9f855e2` binary audit | PASS on integrity, ABI, Fix A, Fix B, recorder; one build-artifact caveat |
| D | `ses_d7608633effeqqTGnNVwxtXNVn` | repository integration/publication | per-repo plan; DDK has no user-owned remote; pvr-reverse is the publishable target |

Parent verification of the important conclusions: the vendor mask at
`0x1a200` (`mov x8,#-0x710`), the 24-entry vendor heap table, the 264
import CRCs, the three recorder BL sites, the `MMU_MapPMRFast(...,0,...)`
call in the non-sparse path and the absence of
`SUPPORT_SECURE_ALLOC_KM` in `config_kernel.h` were re-checked directly
in the binaries and sources.

## 2. Candidate audit (`d9f855e2`)

| Item | Result |
|---|---|
| SHA256 | `d9f855e29e473176dedfba62e4c7cf28489e7e23b3d013017adfa5e414180d3e` (matches expected) |
| Build ID | `ac6ddd4270b3dccf` |
| vermagic | `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64` |
| Imports | 264, all CRCs equal to the vendor module; only the 3 vendor-only imports absent (`find_pid_ns`, `init_pid_ns`, `put_pid`) |
| Fix A (`DevmemXIntMapPages` mask) | present: `19f54 mov x8,#-1808` (`~0x70F`), matches vendor |
| Fix B (PM Meta heap) | present: 24 entries, entry 23 `PM Meta Protected`, base `0xFA00000000`, size `0x40000000`, flags `0x1`, NULL callbacks; all 24 rows match the vendor table |
| Event recorder | retained: `RGXEventRecord`, `RGXEventRecordShow`, `gasEventRecords` (32 x 40 bytes), all params, exactly 3 BLs at `0x64e58/0x64eac/0x64ecc` |
| Reproducibility | a fresh relink of the same objects reproduced the hash bit-exactly |
| Unintended changes | none in code; the whole disassembly diff vs `1ddadce8` is heap-table-derived (33 line-number immediates, the heap bitmask, loop bound, size check) |

Caveat (Worker C, not a functional blocker): nine `__crc_RGXHWPerf*`
symbols are WEAK UND in `d9f855e2` instead of ABS, because
`module_common.o` was recompiled without the genksyms `.ver` link step.
`pvrsrvkm` loads and runs (proven on hardware), and its import ABI
(`__versions`) is unchanged; only a hypothetical module importing
`pvrsrvkm` exports would be affected.

## 3. Source state

Uncommitted fixes in the DDK tree:

| File | Change |
|---|---|
| `services/server/common/devicemem_server.c` | `DevmemXIntMapPages` flag mask `~0x8EF` -> `~0x70F` (vendor mask) |
| `include/rogue/rgx_heaps.h` | `RGX_PM_META_HEAP_IDENT "PM Meta Protected"` |
| `include/rogue/rgxheapconfig.h` | `RGX_PM_META_HEAP_BASE 0xFA00000000`, `RGX_PM_META_HEAP_SIZE 1 GiB` |
| `services/server/devices/rogue/rgxinit.c` | one `gasRGXHeapLayoutApp[]` row, matching vendor entry 23 |

Known vendor-parity gaps (documented, not fixed this round): the vendor
`RGXValidateAddressPermissions` callback is absent, and the non-sparse
`DevmemIntMapPMR2` path passes 0 instead of the reservation PMR flag mask,
so the PM-meta PTE protection bit is not set. Worker A classified both as
protection-semantics gaps that cannot cause the current functional
failure.

## 4. Hardware run

Procedure: cold-boot file swap of `d9f855e2` (no `rmmod`), `adb reboot
recovery` into Debian, loaded-module verification, then tests.

- Loaded module verified: file hash `d9f855e2...`, `pvrsrvkm` 1228800,
  `event_recorder*` parameters present, `/proc/pvr/gpu00` present.
- `icdtest2` (device initialization): **PASS**. The heap list now has 11
  entries including `PM Meta Protected` (`pm_meta=10`),
  `pm_meta_heap_init -> 0`, `memctx_init -> 0`, `pvr_winsys_create -> 0`,
  `vkCreateInstance -> 0`, `vkEnumeratePhysicalDevices -> 0 count=1`.
- Triangle: exactly one run with the recorder armed
  (`event_recorder_enable=1`, max 32), FW log groups
  `main,cleanup,pm,pow,hwr`, `PVR_DUMP_STREAM=1`, `timeout 40`.
  `debug_dump` was **not** read.
- Outcome: the run hung; the SSH command did not return and the phone
  watchdog-reset to Android. No output survived: the log file was lost in
  ext4 replay (only a zero-length `init.log` remained) and the journal has
  no kernel entries for that boot. No pstore/ramoops record exists.

Not proven: whether `vkCreateDevice` succeeded. The run did not fail fast
with the Round 90 device-creation error, which is consistent with reaching
submission, but a hang inside device creation would look the same. No
pixels were read back and no claim of rendering is made.

## 5. Restore

The vendor module was restored by file swap and a reboot:
`/lib/modules/.../pvrsrvkm.ko` = `6843bf0e...486d2c`, loaded `pvrsrvkm`
1261568, no `event_recorder` parameter, `/proc/pvr/gpu00` present,
`[drm] Initialized pvr 1.18.6267915`. Debian boots normally.

## 6. Publication

- Mesa (`mesa-pvr/mesa`, branch `ge8322-bringup`, fork
  `Ahmed234567890/mesa-pvr-ge8322`): no new changes this round; nothing
  staged.
- DDK (`ums9230-ddksrc`): the two fixes are committed locally as
  `c8978183c` ("accept the vendor mapping-flag mask in
  DevmemXIntMapPages") and `34f06da3c` ("add the PM Meta Protected
  heap"). No user-owned remote exists (origin is a third-party mirror),
  so they are not pushed.
- `pvr-ddk-reverse` (`pvr-reverse`, master): analysis documents pushed in
  `1426936` (rounds 83-88) and `ee6b411` (rounds 89-91). Push
  `fed599f..ee6b411` verified against `origin/master`. Vendor binaries,
  `.ko` files, phone logs and private addresses are excluded.

## 7. Remaining blocker and single best next action

The remaining blocker is the 3D/ISP wedge at the first render submission,
not the heap: device initialization now works. The reason the wedge is
still uncharacterised is that the evidence dies with the watchdog reset.

Best next action: on the next authorized run, keep the workload but stream
the evidence to the host while it runs - start the triangle in the
background on the phone, and concurrently loop on the host reading
`/sys/module/pvrsrvkm/parameters/event_recorder` and
`/proc/pvr/gpu00/firmware_trace` over SSH into host files every second.
The host keeps everything received before the hang, independent of the
phone's page cache, so the next reset cannot destroy it. No `debug_dump`
is involved.
