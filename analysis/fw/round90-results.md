# Round 90 - PM Meta heap fix; device initialization reached

Authorized deployment of `1ddadce8...` executed, one device-initialization
test and no triangle submission (blocked at `vkCreateDevice`), vendor
module restored and verified. A second source-level blocker was then
root-caused, fixed, built and statically verified (`d9f855e2...`), but
**not deployed**.

## 1. Hashes

| Image | SHA256 |
|---|---|
| Vendor original before deployment | `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c` |
| Deployed candidate | `1ddadce81519da13e97047e078159e007fb077d74ac12d4f8b0cf23eb61bf045` |
| Vendor original after restore | `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c` |
| New candidate built this round (NOT deployed) | `d9f855e29e473176dedfba62e4c7cf28489e7e23b3d013017adfa5e414180d3e` |

## 2. Candidate audit before deployment (independent)

- SHA256 verified twice (host and phone).
- Build ID `599bd9a4c63b7704`; vermagic
  `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`.
- `__versions`: 264 entries, all CRCs equal to the vendor module; only the
  three vendor-only imports (`find_pid_ns`, `init_pid_ns`, `put_pid`)
  absent.
- `DevmemXIntMapPages` at `0x19f54` is `mov x8, #-1808` (`~0x70F`),
  matching vendor `mov x8, #-0x710`.
- Event recorder retained: `RGXEventRecord` at `0x64f48`,
  `RGXEventRecordShow`, all `event_recorder*` param symbols, and exactly
  three `BL 0x64f48` call sites at `0x64e58`, `0x64eac`, `0x64ecc` inside
  `RGXScheduleCommandAndGetKCCBSlot`.
- Full-text diff against the previous candidate: the mask change plus
  four `mov w2,#<line>` constants shifted by the 4 added source lines.
  This corrects the Round 89 statement that "exactly one instruction
  changed" (only the `DevmemXIntMapPages` function had been compared).

## 3. Deployment and loaded-module verification

Cold-boot file swap as documented (no `rmmod`), then `adb reboot recovery`
into Debian. After boot:

- `/lib/modules/.../pvrsrvkm.ko` = `1ddadce8...`.
- `lsmod`: `pvrsrvkm` 1228800.
- `event_recorder`, `event_recorder_enable`, `event_recorder_max` present;
  readout `enable=0 max=32 seq=0 overflow=0 entries=0`.
- `/proc/pvr/gpu00` present.

## 4. Device-initialization test (icdtest2)

`icdtest2` (`vkCreateInstance` + `vkEnumeratePhysicalDevices`) with the
native ICD:

- `memctx: int_ctx_create -> 0`; 10 heaps enumerated
  (`general=1 pds=3 rgn=-1 transfer=5 usc=4 vis=9 pm_meta=-1`).
- `create_and_map`/`vma_map` -> 0 on every heap: **the Round 89
  `DevmemXIntMapPages(flags=0x303) INVALID_PARAMS` failure is gone**.
- `memctx_init -> 0`, `pvr_winsys_create -> 0`, `vk_physical_device_init -> 0`.
- `icd vkCreateInstance -> 0`, `icd vkEnumeratePhysicalDevices -> 0 count=1`.

Milestone 1 (native Mesa device creation) and milestone 2 (native memory
mapping) are reached.

## 5. Triangle submission

Not performed. `vkCreateDevice` failed:

```
MESA: warning: pvr_arch_srv_job_render.c:429: PM Meta Protected heap is
required by RGXCreateHWRTDataSet2() (VK_ERROR_INITIALIZATION_FAILED)
PVRDBG[arch]: dummy_rt_init -> -3
vkCreateDevice(pd, &dci, NULL, &dev) -> -3 (FAIL)
```

Captured evidence from the authorized run:

- Host recorder: 21 events, `overflow=0`, all `res=0`
  (DM0/2/3/4 ENTER-SLOT-EXIT, KCCB slots 3,5,7,9,11,13,15, write/read
  offsets 2..16).
- Firmware trace: power/clock init only; no PM, HWR or 3D records.
- `dmesg`, ICD init log, triangle log.
- **`debug_dump` was not read** (explicitly excluded after Round 89).
- PDS stream: no `PVRSTREAM` dump, because no command was submitted.
- No pixels rendered; no triangle was submitted.

Hypotheses A (PM handshake), B (PM context busy) and C (PDS/launch) are
**not tested**: the failure is in device setup before any 3D dispatch.

## 6. New blocker root cause: missing PM Meta Protected heap

The ICD requires a KM heap named `PM Meta Protected` for
`RGXCreateHWRTDataSet2()` (`pvr_srv.c`, `pvr_arch_srv_job_render.c:428`).
Our KM enumerated 10 heaps with `pm_meta=-1`.

The vendor module is unstripped and contains
`gasRGXHeapLayoutApp` (`.rodata` offset 0xe318, size 0x6c0 = 24 x 0x48).
Parsing it (name via relocation, base/length/flags/callbacks) gives 24
entries; our source table had 23. The single missing vendor entry is:

```
"PM Meta Protected"  base=0x00FA00000000  length=0x0040000000 (1 GiB)
reserved=0  log2=0  pfnPresent=NULL  pfnInit=NULL  pfnDeInit=NULL  flags=0x1
```

All other 23 entries match the vendor table in name, base, length,
reserved length, alignment and instance flags.

## 7. Fix implemented and statically verified (NOT deployed)

Source changes (all in the DDK tree, no commit):

| File | Change |
|---|---|
| `driver/include/rogue/rgx_heaps.h` | `RGX_PM_META_HEAP_IDENT "PM Meta Protected"` |
| `driver/include/rogue/rgxheapconfig.h` | `RGX_PM_META_HEAP_BASE 0xFA00000000`, `RGX_PM_META_HEAP_SIZE RGX_HEAP_SIZE_1GiB` |
| `driver/services/server/devices/rogue/rgxinit.c` | one `gasRGXHeapLayoutApp[]` entry matching the vendor row |

Build: `rgxinit.o` and `module_common.o` recompiled with the exact recorded
kbuild clang 11.0.1 commands, then `pvrsrvkm.o` and `pvrsrvkm.ko` relinked
with the recorded `ld.lld` commands.

Static verification of `d9f855e2...`:

- Heap table now has 24 entries and matches the vendor table entry for
  entry (names, base, length, reserved, alignment, flags); the
  `pfnPresent` fields resolve to the same local functions
  (`BRN65273IsPresent`, `BRN63142IsPresent`, `SignalSnoopingIsPresent`,
  `FBCDescriptorIsPresent`, `FBCLargeDescriptorIsPresent`,
  `TextureStateIsPresent`).
- Entire disassembly diff against `1ddadce8` is explained: 66
  `mov w2,#<line>` constants (+1 line), the heap-table-derived
  `movk w24` bitmask, `cmp x26,#23 -> #24` loop bound and
  `cmp x25,#1656 -> #1728` size check.
- vermagic unchanged; `__versions` still 264 entries with vendor-equal
  CRCs (same three vendor-only imports absent).

## 8. Remaining blocker and next action

The only blocker between the current state and the first 3D submission is
the missing PM Meta heap, and the fix is built but not loaded. The single
best next action is to authorize deployment of `d9f855e2...` and repeat
the one-triangle capture (recorder + FW trace + `PVR_DUMP_STREAM`, no
`debug_dump`), then restore the vendor module.

## 9. Artifacts

- `analysis/round90/phone-exp-r90/` - init.log, tri.log, recorder.txt,
  ftrace.txt, dmesg.txt pulled from the phone.
- `analysis/round90/build/` - exact compile commands.
- `analysis/round90/candidate_hashes.txt`.
