# Round 28 - first 3D PDS launch investigation

## 1. Starting state

TA fixed and verified (`f1263ed1397`): the TA completes, writes its partial
render fence and produces no TA HWR recoveries. The 3D DM still locks up.

## 2. CMD3D ABI corrected (evidence-based)

Three independent sources agree on the DDK 1.18 layout:

1. FW alignment table (`rgx.fw` @0x174f0): CMD3D = 352 (0x160), s3DRegs@16.
2. FW 3D handler (`FUN_c000e5a8`, CMD3D = command + 0x10) reads every field
   of the corrected table (see section 3).
3. Vendor `libsrv_um.so` (DDK 1.18): stores `0x160` as the 3D command size
   (0x41a26, 0x41e94 next to the 0x48 TA size) and fills render flags at
   `[cmd+0x150]` (0x425ac..0x42658).

Additional register identifications from the DDK register map
(`rgx_cr_defs_km.h`):

- MMR 0x0f08 = RGX_CR_ISP_RENDER (FW clears it, then writes 3 to start).
- MMR 0x0f38 = RGX_CR_ISP_CTL (fed from s3DRegs+0x30).
- MMR 0x1038 = RGX_CR_ISP_STATUS.
- The HWR "Extra Registers Check" samples 0x5038 ISP_PDS_CHECKSUM,
  0x5040 ISP_TPF_CHECKSUM, 0x5058 PBE_CHECKSUM, 0x5060 PDS_DOUTM_STM_SIGNATURE
  (all stuck at 0 during the hang) plus 0x40d8 and 0x6050..0x6068.

New Mesa layout (`pvr_rogue_fwif.h`, static asserts enforced):

| regs off | field |
|---:|---|
| 0x000 | usc_clear_register[8] |
| 0x020 | usc_pixel_output_ctrl |
| 0x024 | isp_bgobjdepth |
| 0x028 | isp_bgobjvals |
| 0x02c | isp_aa |
| 0x030 | isp_ctl |
| 0x034 | event_pixel_pds_info |
| 0x038 | event_pixel_pds_code |
| 0x03c | view_idx |
| 0x040 | event_pixel_pds_data (u64) |
| 0x048..0x070 | isp_scissor/dbias/oclqry/zlsctl/zload/zstencil bases |
| 0x078 | pbe_word[8][2] |
| 0x0f8 | tpu_border_colour_table |
| 0x100 | pds_bgnd[3] |
| 0x118 | pds_pr_bgnd[3] |
| 0x130 | pds_bgnd_mirror[2] |
| 0x150 (cmd) | flags |
| 0x154 (cmd) | zls_stride |
| 0x158 (cmd) | sls_stride |
| 0x15c (cmd) | execute_count |

`sizeof(cmd_3d)` is now 352 with asserts for regs@16, flags@0x150,
zls@0x154, sls@0x158, execute_count@0x15c.

The parser now:
- copies two PBE words per target (the KMD stream carries three),
- sets `event_pixel_pds_code` to the static EOT code offset
  (`FWIF_PDS_HEAP_EOT_OFFSET_BYTES` = 0x80, uploaded once at device init),
- stores the per-job EOT data address as u64,
- fills `pds_bgnd_mirror[0..1]` from `pds_bgnd[0..1]` (the FW polls until
  they are equal).

## 3. Hardware result after the ABI correction

Fresh boot, clear-only workload, no knobs:

- TA: `TA(0/0+0)`, `TA finished` - still clean.
- 3D: `3D(2/2+0)`, `DM3 has locked up`, `USC slots: 0 used by DM3`.
- The FW trace now prints the *correct* ISP state:
  `Updating Tiles In Flight (Dusts=1, PartitionMask=0x000003ff, ISPCtl=0x00023000)`
  where before the fix it printed ISPCtl=0x0. ISP_CTL (MMR 0xf38) is now fed
  from the right field.
- Output buffer still black; compute still works (`data[0]=42 data[1]=15`).

## 4. The 3D wedge is independent of s3DRegs

`PVR_ZERO_3D_REGS=1` (all of s3DRegs zeroed) produces the same lockup, and
poisoning `event_pixel_pds_data` earlier produced no MMU fault. The 3D never
launches a USC/PDS program regardless of register content.

## 5. What the FW does (timeline)

1. TA phase completes; UFO PR fence written (`0xc003a008 = 1`); PR check passes.
2. RTD load for the 3D: "3D RTData 0xc0038a80 ready on HW context 0".
3. "Updating Tiles In Flight": ISP_CTL/USC pixel output control written.
4. `Kick 3D: FWCtx 0xc0038568 @ 472, Partial render:0`.
5. FW 3D handler programs ISP registers (including ISP_RENDER = 3 to start the
   ISP in its render path) and returns.
6. The ISP never runs the EOT PDS: ISP_PDS_CHECKSUM / PBE_CHECKSUM /
   PDS_DOUTM signatures stay 0, USCSlotsUsedByDM = 0.
7. HWR declares DM3 locked up after its checks and resets the GPU.

Last confirmed stage: 4 (command delivered and decoded). First stage that
cannot be established: whether the ISP actually starts and accepts tiles.

## 6. Open questions / next steps

- Whether the ISP start (ISP_RENDER=3) is reached for our command, and if so
  why the EOT PDS is never scheduled.
- The exact PCI-style register identity of 0x618 (FW writes 0x80 there) is not
  in the KM register map; it is FW-only.
- The TA's tiling output (region headers / tail pointers) could also be the
  missing input for the 3D. The TA stream uses a minimal PPP state (3 words:
  TA header preset-terminate + clip bounds), which is structurally complete,
  but the TE-side register set fed from HWRTData was never validated against
  a working run.

## 7. Artifacts

- Phone logs: `persist/logs/phone/round28/exp-abi1`, `exp-live`.
- Mesa commits: corrected 3D ABI + static asserts.
