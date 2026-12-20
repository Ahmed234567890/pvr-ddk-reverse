# Round 99 - same-application command diff; ISP kick reached, no PDS fetch

Status: **no verified fix yet**. This round produced a same-application
vendor/Mesa 3D command comparison, eliminated the PBE words and the
`pds_bgnd_mirror`/FWCC-resume leads, and showed that neither the background
nor the EOT PDS program is ever fetched.

## 1. State

- Phone in Debian, vendor `pvrsrvkm` loaded (`6843bf0e...`), gated
  `pvr_dump` loaded and inactive, `/dev/dri/card0/card1/renderD128`
  present, `kms-console` running, no GPU client active.
- Mesa ICD `/opt/vk-a64/libvulkan_powervr_mesa.so`
  `84831b50...` (build-a64, Dec 20 12:38).
- `/root/pvrsrvkm.ko.orig` preserved; no module was removed or replaced.

## 2. Same-application 3D command comparison

`vk-tri1` is a 1x1 render (clear + triangle + readback) with the same
source, shaders and SPIR-V on both stacks: the vendor build is
`/opt/pvr-native/vk-tri1` (armhf/bionic) and this round's Mesa build is
`/root/vktri-a64/vk-tri1-a64` (aarch64/glibc, compiled on the phone with
`gcc -O1 -o vk-tri1-a64 vk-tri1.c -lvulkan`). The 3D command was captured
with the `PVRSRVRGXKickTA3DKM` kprobe on both stacks.

Word index `dNN` is `cmd + 4*NN`; `regs = cmd + 0x10`.

| field | vendor (working) | Mesa (failing) | note |
|---|---|---|---|
| `pbe_word[0][0].hi` | `0x02000001` | `0x02000001` | **identical for the same app** |
| `pbe_word[0][1]` | `0` | `0` | **identical for the same app** |
| `event_pixel_pds_info` | `0x00000021` | `0x00000201` | still differs |
| `event_pixel_pds_code` | `0x00000201` | `0x00000080` | PDS heap layout |
| `event_pixel_pds_data` | `0x00074020` | `0x00011980` | PDS heap layout |
| `isp_scissor_base` | `0x000532c0` | `0x0000a800` | heap allocation |
| `pds_bgnd[0..2]` | `0x73a40/80`, `0/74030`, `0x10001/800000` | `0x11600/40`, `0/119c0`, `0x10001/800000` | `pds_bgnd[2]` identical |
| `pds_pr_bgnd[0..2]` | all zero | copy of `pds_bgnd` | still differs |
| `pds_bgnd_mirror` block | previous background state | copy of `pds_bgnd` | dead in this path, see 3 |
| flags (`cmd+0x150`) | `0x00080000` | `0` | SPMSCRATCHBUFFER, tested before |

The earlier "unexplained" PBE values were an artifact of comparing two
different applications. For the same app they match exactly, so the PBE
words are no longer a lead.

`pds_info` was then overridden to the vendor value with
`PVR_3D_RAW=0x24=0x21`. The knob printed
`PVR3DRAW: regs+0x24 = 0x21` for both submitted 3D commands and the
triangle still did not render. This is now a clean single-variable
negative.

The TA command for the same app was captured too: TA flags are
`0x00100003` on both stacks (paired tiles + first/last kick), so the
paired-tile change is validated. The remaining TA differences are heap
addresses and `d10`/`d11` (VDM PDS state word / view word), which are not
understood yet but do not stop the TA from completing.

## 3. Corrections to earlier analysis

- **`pds_bgnd_mirror` is not polled.** `FUN_c000e5a8` compares
  `pds_bgnd[0..1]` with the mirror and puts `1`/`0` in `$9`, but on the
  normal path `$9` is overwritten at `c000ea6c` (`move $9, $5`) before the
  store to MMR `0x6d0` at `c000eaea`. The value written to `0x6d0` is
  `0x7f`, or `0x1f` when CMD3D flags bit 15 is set - identical for the
  vendor and Mesa streams. The mirror difference is therefore not
  causal.
- **`FWCC.ui32FWComCtxFlags` (FWCC+0x1c) is zero at kick time on both
  stacks.** A kprobe on `PVRSRVRGXKickTA3DKM` reading
  `[psServerCommonContext+0x10] -> FWCC` and `[memdesc cpuva+0x1c]`
  returned `ta_flags=0 td_flags=0` for the Mesa run (FWCC
  `0xc00384c0`/`0xc0038568`) and for the vendor run (`0xc0038540`...).
  The ISP restore/`RESUME_EN` path is skipped on first use for both, so
  this gate is closed as a vendor-vs-Mesa difference.

## 4. The ISP kick handshake is reached

- At the DM3 dispatcher call site (`c00061c0`) the fifth stack argument
  is zero (`sw $zero, 0x10($sp)`), so inside the handler
  `[sp+0xb8] & 1 == 0` and `[sp+0xb8] & 2 == 0`.
- The `Kick 3D` firmware trace (ID `0x700a1078`) is emitted at
  `c000f1a0`, immediately before `c000f1b4 b 0xc000ec42`.
- From `ec42` with `[sp+0xb8]&1 == 0` the control flow goes through
  `ed4a` (bit 11 of `[gp-0x153c]`), then `ec52` (bit 18), and every
  converging path reaches the handshake at `ec5e` (`0xf00 = 1`, read
  `0x1160/0x1164`, store to the kick object, clear `MTS_SCHEDULE`).
  `f0da` (bit 18 set) also ends at `ec5e` at `c000f0e0`/`c000f136`.

So the ISP is kicked in the failing run. The stall is after the kick.

## 5. No PDS fetch happens

Two probes wrote an unmapped address (`0x0ffffff0`) into fields that
`FUN_c000e5a8` programs into PDS registers:

- `PVR_3D_RAW=0x28=0x0ffffff0` (EOT code address -> MMR `0x628`):
  no BIF/MMU fault in dmesg, same lockup.
- `PVR_3D_RAW=0xf0=0x0ffffff0` (background PDS shader address ->
  MMR `0x6a0`): no BIF/MMU fault, same lockup.

Neither the pixel-event (EOT) nor the background PDS program is fetched,
so the ISP never dispatches a PDS task for this 3D command.

## 6. Workload variations that also fail

- Same 1x1 workload as the working vendor reference: fails on Mesa, so
  the stall is not size-dependent.
- `loadOp = VK_ATTACHMENT_LOAD_OP_DONT_CARE` (`vk-tri1-noclear noclear`):
  still fails, so the load-op background program alone is not the
  trigger.

## 7. Interpretation

The ISP accepts the 3D kick but never starts a phase
(`RGX_CR_PERF_3D_PHASE = 0`), never allocates a USC slot and never fetches
a PDS program. The command content the handler consumes is now
equivalent to the vendor's for the same application (PBE words identical,
`pds_info` override negative, flags previously tested, mirror dead), and
FWCC flags match at kick time. What remains different is either the
PDS program contents/layout at Mesa's heap addresses, the ISP
context/tile-list state, or an ISP configuration written through a path
that has not been decoded yet.

## 8. Next steps

1. Decode the ISP 3D start condition from the firmware: what the ISP needs
   before it dispatches the first background PDS task (region header/tail
   pointer consumption, `0xf18`/`0xf20`/`0xfa8` state, `0x618`).
2. Compare the PDS background and EOT programs Mesa uploads against the
   vendor programs (vendor `libsrv_um.so` contains the code generator; the
   vendor heap addresses can be read from the vendor command).
3. Check whether `pds_pr_bgnd` must be zero for a non-PR kick.
4. Only after the 3D works: games (SDL2/KMSDRM GLES, Weston Vulkan),
   Wayland/X11 acceleration, and hardware video encode/decode.

## 9. Phone state

Vendor module loaded, `/root/pvrsrvkm.ko.orig` preserved, `pvr_dump`
loaded and inactive, no kprobe left installed (`kprobe_events` empty),
no GPU client running. Test binaries were added under `/root/vktri-a64/`
only.

## 10. Region header contents (PVR_DUMP_RGN)

A `PVR_DUMP_RGN` debug knob was added to the Mesa fork
(`16c4860727b`): the region header BO is allocated with CPU access and
dumped when the RT dataset is destroyed.

- 64x64 `vk-triangle-diag`, region header at `0x8000092000`:
  `00000001 00000100 00030000 03000000 00000000 00000001 00001400
  20120000` then further entries with `...1200` PMC-like addresses
  (`0x1200`, `0x1260`, `0x1280`, `0x12a0`). The second RTData instance is
  all zero.
- 1x1 `vk-tri1`, region header at `0x8000089000`: only word 0 is
  `0x00000014`, everything else zero (consistent with a single tile).

So the TA does produce a populated region header for real geometry and
the HWR recovery does not wipe it. The dump runs at teardown, after the
HWR recovery, so it cannot show the in-flight state.

## 11. HWRTData creation parameters and clear-only output

A kprobe on the DDK bridge entry points
`PVRSRVBridgeRGXCreateHWRTDataSet{,2}` (both stacks call the `...2`
variant) read the RT dataset parameters from the kernel IN struct:

| field | vendor | Mesa |
|---|---|---|
| `ui64FlippedMultiSampleCtl` | `0x88` | `0x88` |
| `ui64MultiSampleCtl` | `0x88` | `0x88` |
| `ui32ISPMtileSize` | `0x10001` | `0x10001` |
| `ui32MTileStride` | `1` | `1` |
| `ui32PPPScreen` | `0` | `0` |
| `ui32RgnHeaderSize` | `1` | `1` |
| `ui32TEAA` | `0` | `0` |
| `ui32TEMTILE1/2` | `0x40000` | `0x40000` |
| `ui32TEScreen` | `0` | `0` |
| `ui32TPCSize` | `8` | `8` |
| `ui32TPCStride` | `0` | `0` |
| `ui16MaxRTs` | `1` | `1` |

All RT dataset parameters are identical, so TPC/region-header/mtile
configuration is not the difference.

Finally, `vk-triangle-diag clear` (clear-only render with the distinctive
clear colour `0.25/0.5/0.75`) reads back **all black**. The ISP does not
execute even the background/load-op clear, which agrees with the zero
phase count and the missing PDS fetches.

## 12. Vendor GPU memory dump via gdb inferior calls

`ptrace` cannot read the `/dev/dri/renderD128` mappings of the vendor
process (VM_PFNMAP memory), so gdb `dump memory` fails on them. Instead,
the inferior itself was asked to write its own mappings out: gdb stops at
`vkWaitForFences` (after the 3D submit) and calls `open`/`write`/`close`
in the inferior for every `renderD128` mapping. 27 mappings (1.3 MB) were
saved in `analysis/round99/vendor-gpu-maps/`.

Searching those dumps for the PDS EOT program: `vm_09.bin` contains
`f0040101 f4000002` at 0x54 and 0x5c, and the neighbouring constants
`00081a20`/`90000002` also match the EOT data segment Mesa writes. The
vendor EOT program is therefore the same two PDS instructions as Mesa's
(`DOUTW`, `DOUTU`+`HALT`); it is not the difference.

The mapping-to-PDS-heap-offset relation is not established yet, so the
vendor background program has not been located in the dumps.

## 13. Firmware patching experiments

The Debian root filesystem is on the SD card (`/dev/mmcblk1`), and
`/vendor/firmware` is a tmpfs populated at boot by
`android-modules-setup.sh` from `/lib/firmware`. Patching therefore
touches the SD card only; the eMMC is never written and a reboot reloads
whatever is in `/lib/firmware`.

- Original firmware backed up at `/root/fw-patch/rgx.fw.orig`
  (`sha256 e3be1720...`), same image as the analysed `fw-analysis/rgx.fw`.
- Offset mapping: vaddr = file offset - 0x14c8.
- microMIPS instructions assembled with
  `mipsel-linux-gnu-as -mmicromips` on the phone.

| patch | vaddr / file off | change | result |
|---|---|---|---|
| A | `0xc000e668` / `0xfb30` | `beq $2,$fp,0xe6ca` -> `move $2,$zero; nop` (always take the normal path after the PM select) | 3D still stalled, `nonblack=0`, HWR recovery |
| B | `0xc000eb88` / `0x10050` | `lbu $4,0x1c($18)` -> `li $4,1; nop` (force the ISP context restore / `RESUME_EN` path) | 3D still stalled, `nonblack=0`, HWR recovery |

Both patched images booted (driver and firmware status OK), so the
firmware accepts modified images. Neither the PM early return nor the
ISP restore path is the cause of the stall. The stock firmware is
restored in `/lib/firmware`; the running instance reverts on the next
reboot.

## 14. Third firmware experiment and vendor context dump

- Patch C: `0xc000ec82` `li16 $3,1` -> `li16 $3,3` and `0xc000ec90`
  `sw $5,0x34($19)` -> `sw $3,0xf08($4)` (force `ISP_RENDER = 3`,
  FAST_SCALE, at the end of the 3D handler while keeping the MTS clear).
  Result: still stalled, `nonblack=0`. Combined with patches A and B this
  eliminates the PM return path, the ISP restore/`RESUME_EN` path and the
  ISP render mode as the cause.
- Stock firmware restored in `/lib/firmware` (`e3be1720...`).
- Vendor process rw mappings dumped at `vkQueueSubmit` entry (87
  mappings) to look for `RGXFWIF_3DCTX_STATE`; the FWCC and context state
  live in kernel-only PMRs, so they are not present in the process. The
  vendor context-state contents remain unobservable.
- Remaining vendor-vs-Mesa kernel-level difference: the vendor issues an
  RGXTA3D command with function id 14 (24-byte IN, 12-byte OUT) that Mesa
  never issues and that is not in the DDK 1.18 source drop. Not yet
  identified.
