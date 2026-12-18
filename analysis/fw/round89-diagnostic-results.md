# Round 89 - authorized 3D diagnostic capture: execution results

Status: the authorized deployment/capture/restore cycle was executed.
The capture did **not** reach a 3D submission: the native ICD failed at
device creation against the instrumented KM. The vendor module was
restored and verified. The blocker was then root-caused statically, fixed
in the KM source, rebuilt and statically verified - the fixed module is
**not** deployed.

## 1. Hashes

| Image | SHA256 |
|---|---|
| Vendor original (phone + `/root/pvrsrvkm.ko.orig` + host copy) | `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c` |
| Deployed instrumented candidate | `404189260ddd84cb0ba01315cc6ea9ee8631360d7e7e6d91bd21ea0a8b55f81f` |
| Superseded recorder build (not used) | `67bd9322a15dadd5265976d8d36a82a53a3be6016e564ddb675f7e33adcfff33` |
| New fixed candidate (built, NOT deployed) | `1ddadce81519da13e97047e078159e007fb077d74ac12d4f8b0cf23eb61bf045` |
| Phone ICD used for the run | `404436a412cb1f920e423a49a19841111591e72d877ceed6704b8bc5d9ec0275` |

## 2. Timeline (2026-12-18, phone timezone +03:00)

| Time | Event |
|---|---|
| 16:09 | Preflight: vendor module, `.orig` backup and candidate hashes verified over SSH; recorder params absent on the running vendor module. |
| 16:13 | Candidate copied to `/root/pvrsrvkm.ko.new`, hash re-verified (`40418926...`). |
| 16:14 | File swap verified (`40418926...`), `sync`, reboot. The reboot landed in Android (Debian is entered via `adb reboot recovery`). |
| 16:14 | `adb reboot recovery` -> Debian. Instrumented module loaded: `event_recorder*` params present, recorder `enable=0 max=32 seq=0 overflow=0 entries=0`. |
| 16:15 | First triangle invocation aborted immediately: `/dev/dri/card1`, `renderD128` and `/dev/pvr_sync` were missing. |
| 16:15 | Nodes created as the documented runner does; second invocation reached the driver and failed in `memctx_init` (see section 3). |
| 16:18 | `debug_dump` read hung the driver (known hazard) despite `timeout 5`; watchdog reset the phone to Android. |
| 16:20 | `adb reboot recovery` -> Debian; vendor module file restored and hash verified (`6843bf0e...`). |
| 16:21 | Phone logs copied to the host; reboot. |
| 16:25 | Debian booted with the vendor module: `pvrsrvkm` 1261568, no `event_recorder` parameter, `/proc/pvr/gpu00` present, `[drm] Initialized pvr 1.18.6267915`. |
| 16:31 | KM fix compiled and relinked; new candidate `1ddadce8...` verified statically. |

## 3. What failed and why

`vk-triangle` reached ICD device creation but not command submission. The
ICD log:

```
PVRDBG[bo]: carveout: reserve_addr -> 0 reservation=0x9
PVRDBG[bridge]: DevmemXIntMapPages result=0 err=3 pages=16 phys=0 virt=0
                flags=0x303 pmr=0x8 res=0x9
MESA: warning: pvr_srv_bridge.c:965: PVR_SRV_BRIDGE_MM_DEVMEMINTMAPPAGES
      failed, PVR_SRV_ERROR: 3
PVRDBG[srv]: memctx_init -> -5
PVRDBG[pdev]: pvr_winsys_create -> -5
[Vulkan Loader] ERROR: vkGetPhysicalDeviceProperties: Invalid physicalDevice
EXIT=134
```

`PVR_SRV_ERROR 3` = `PVRSRV_ERROR_INVALID_PARAMS`. The kernel-side
`DevmemXIntMapPages` rejected `flags = 0x303`
(`GPU_READABLE | GPU_WRITEABLE | GPU cache-mode 3`).

Evidence that this rejection is a KM defect, not a bad ICD request:

- Vendor `DevmemXIntMapPages` at `pvr-reverse/asm/pvrsrvkm.full.dis.S`
  line 36411:
  `1a200: mov x8, #-0x710` / `1a204: tst x25, x8` / `1a208: b.ne reject`.
  The accepted mask is therefore `~(-0x710) = 0x70F` - which **includes**
  the GPU cache-mode bits 8..10.
- The local reimplementation in
  `persist/ddk-1.18-source/ums9230-ddksrc/.../services/server/common/devicemem_server.c`
  checked `~0x8EF` (bits 0..3, 5, 7, 11), rejecting bits 8..10:
  `0x303 & ~0x8EF = 0x300 != 0` -> `PVRSRV_ERROR_INVALID_PARAMS`.
  With the vendor mask: `0x303 & ~0x70F = 0`.

Last confirmed successful stage: the ICD opened the render node, created a
carveout PMR and reservation, and the bridge call was dispatched into the
KM. First confirmed unsuccessful stage: the KM flag validation in
`DevmemXIntMapPages`, during `memctx_init`, before any KCCB command was
scheduled (recorder `seq=0`).

## 4. Capture evidence actually obtained

- Host scheduling recorder: **empty** (`enable=1 max=32 seq=0 overflow=0
  entries=0`) - no command entered `RGXScheduleCommandAndGetKCCBSlot`, so
  no ENTER/SLOT/EXIT records exist.
- Firmware trace: power/init and deinit records only; no `Kick TA`,
  no `Kick 3D`, no DM3 record.
- `debug_dump`: read hung; nothing was captured (watchdog reset).
- `event_pixel_pds_info`: not captured (no 3D command was submitted).

No claim is made about `FUN_c0012d7c`'s return value or ISP_RENDER at the
FW handler entry/exit; those were not captured.

## 5. Hypothesis status (A: PM handshake, B: PM context busy, C: PDS/launch)

**None of A/B/C is tested or ruled out.** The run failed in the KM memory
mapping path before the 3D dispatch, so it produced no evidence for or
against any of them. The only ruled-out explanation for this run is
"ICD or command stream": no GPU command was submitted.

## 6. Fix implemented and statically verified (not deployed)

Source change (`devicemem_server.c`, `DevmemXIntMapPages`):

```
- if ((ui64Flags & ~IMG_UINT64_C(0x8EF)) != 0U)
+ if ((ui64Flags & ~IMG_UINT64_C(0x70F)) != 0U)
```

The comment now cites the vendor instruction at `0x1a200` as the source of
`0x70F`.

Build (exact recorded kbuild commands, clang 11.0.1 r383902 + ld.lld):

1. `clang ... -c -o .tmp_devicemem_server.o devicemem_server.c`
   (command extracted verbatim from
   `.devicemem_server.o.cmd`), then `mv` to `devicemem_server.o`.
2. `ld.lld -maarch64linux -O2 -r -o pvrsrvkm.o <all objects>`
   (from `.pvrsrvkm.o.cmd`).
3. `ld.lld -r -maarch64linux -O2 -T module-common.lds -T module.lds
   --build-id -o pvrsrvkm.ko pvrsrvkm.o pvrsrvkm.mod.o`
   (from `.pvrsrvkm.ko.cmd`).

`pvrsrvkm.mod.o` was not regenerated: every `__crc_*` symbol is unchanged,
so modpost output is unchanged.

Static verification of `1ddadce8...`:

- `llvm-nm --numeric-sort` old vs new: **all symbol addresses identical**;
  all section sizes identical.
- Disassembly differs in exactly one instruction:
  `19f54: mov x8, #-2288` -> `mov x8, #-1808` (= `~0x70F`), matching the
  vendor `mov x8, #-0x710`.
- `modinfo`: vermagic unchanged
  (`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`).
- `__versions`: 264 entries, CRCs identical to the vendor module; only the
  three known vendor-only imports (`find_pid_ns`, `init_pid_ns`, `put_pid`)
  are absent.

The fixed module has NOT been loaded, and the capture has NOT been rerun.

## 7. What remains

- Deploying `1ddadce8...` and repeating the one-triangle capture needs a
  new explicit authorization (cold-boot swap, same procedure).
- For the next capture, read `debug_dump` last (or bound it with the
  `HWRDebugDumpLimit` apphint), because the unbounded read hung the driver
  even under `timeout`.
- Once the ICD initializes, the A/B/C discriminator set from round 88
  applies unchanged (recorder + FW trace + HWR ISP_RENDER/phase/USC +
  `PVR_DUMP_STREAM` PDS decode).

## 8. Raw artifacts

- `analysis/round89/preflight.txt` - pre-deployment hashes and state.
- `analysis/round89/run.log` - ICD failure log.
- `analysis/round89/phone-exp-r89/` - files pulled from the phone.
- `analysis/round89/candidate_hashes.txt`.
- `analysis/round89/build/` - exact compile/link commands and the
  old/new/vendor mask evidence.
