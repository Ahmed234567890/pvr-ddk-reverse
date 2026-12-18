# Round 94 - CMD3D ABI resolved, BIF fault eliminated, ISP stall remains

The CMD3D layout disagreement is settled, the correction is implemented and
validated on hardware, and the `0x80` BIF page fault no longer occurs. The
triangle still produces no pixels: the 3D locks up later in the ISP/PM
path with zero USC slots and zero phase count, and HWR recovery completes
the fence.

## 1. Workers (real subagents)

| Worker | Session | Scope | Outcome |
|---|---|---|---|
| A | `ses_d7562e42dffe6UGhku6O2bsUzr` | firmware `s7`/CMD3D reconstruction | Model 2 proven from caller chain, header-region reads and flags; Mesa regs block is 0x10 too large at the front |
| B | `ses_d7562e42cffeN5U85iG215mupw` | Mesa serialization audit | 25-field ABI table; `PVR_3D_RAW` validated; same 0x10 conclusion |
| C | `ses_d7562e416ffeuiDU9WRg040mgT` | discriminator audit | Round 93 poison values alias (`0x104` -> `0x100`); experiment redesigned; stream dump exposes the final CMD3D |

Parent verification: the firmware stores (`0x40` -> ISP_CTL `0xf38`, `0x48`
-> `0x628`, `0x160` flags, `0x164/0x168` strides), the DDK 1.11 reference
layout, the 28-bit PDS field width, the heap-relative PDS upload offsets,
and the `PVR_3D_RAW` implementation were re-checked directly.

## 2. Resolved CMD3D layout

`s7` is the 16-byte client-CCB command header of the 3D command
(`RGXFWIF_CCB_CMD_HEADER`: type@0, size@4, ext job@8, int job@0xc), and
`CMD3D = s7 + 0x10`, `s3DRegs = CMD3D + 0x10`. The firmware's register block:

| Regs offset | Field | Firmware use |
|---:|---|---|
| 0x00 | `usc_pixel_output_ctrl` | USC block 0x4070 |
| 0x04..0x10 | `usc_clear_register[4]` | USC block 0x4078..0x4090 |
| 0x14 | `isp_bgobjdepth` | MMR 0xf80 |
| 0x18 | `isp_bgobjvals` | MMR 0xf88 |
| 0x1c | `isp_aa` | MMR 0xf30 |
| 0x20 | `isp_ctl` | `RGX_CR_ISP_CTL` 0xf38 |
| 0x24 | `event_pixel_pds_info` | PDS state 0x1780 |
| 0x28 | `event_pixel_pds_code` | MMR 0x628 / 0xfc8 |
| 0x2c | `view_idx` | byte 0x40a0 |
| 0x30 | `event_pixel_pds_data` | MMR 0x620 |
| 0x38 | `isp_scissor_base` | MMR 0xfb0 |
| 0x68 | `pbe_word[8][2]` | 0x1510/0x1550 bank |
| 0xf0 | `pds_bgnd[3]` | 0x6a0/0x6a8/0x6b8 |
| 0x120 | `pds_bgnd_mirror[2]` | polled against 0xf0 |

The previous Mesa structure had `usc_clear_register[8]` first and
`usc_pixel_output_ctrl` at 0x20: everything from `isp_bgobjdepth` onward was
+0x10. Consequently the firmware had been consuming our pixel-output
control as ISP_CTL, our PDS info as bgobjdepth, our PDS code (0x80) as the
ISP scissor base, and our PBE/PDS background words from wrong fields.

## 3. Mesa fix

Files changed (`mesa-pvr/mesa`, branch `ge8322-bringup`):

- `src/imagination/vulkan/winsys/pvrsrvkm/fw-api/pvr_rogue_fwif.h`:
  corrected `struct rogue_fwif_3d_regs` (pixel-output first, four clear
  registers, all later fields shifted), 2 reserved words at 0x130 to keep
  the block 0x140, and 14 new `offsetof` static asserts.
- `src/imagination/vulkan/winsys/pvrsrvkm/pvr_arch_srv_job_render.c`:
  the loader consumes four clear words and skips the remaining four legacy
  stream words (all zero).

Compute and TA paths are untouched (different command structures).

## 4. Builds

- Host: `ninja -C build-pvr-srv` -> 667 targets, exit 0, all new static
  asserts pass.
- Phone: `ninja -C /root/mesa-src/mesa/build-a64` -> exit 0; new ICD
  `82a13d65bdc58da117ff9e7958ccab901773ea6f2b10d58409317558c0ac5d2c`
  (previous `404436a4...` backed up at `/root/libvulkan_powervr_mesa.so.r92`).

## 5. Hardware validation (one run)

- Kernel candidate `d9f855e2...180d3e` deployed by cold-boot file swap
  (no `rmmod`), loaded and verified (`event_recorder` present).
- `icdtest2`: PASS (`pm_meta=10`, `pm_meta_heap_init -> 0`,
  `memctx_init -> 0`, 1 physical device).
- One triangle with the host collector running first, recorder armed, FW
  log groups `main,cleanup,pm,pow,hwr`, `PVR_DUMP_STREAM=1`. No
  `debug_dump`.
- Userspace: `vkCreateDevice -> 0`, `vkQueueSubmit -> 0` (0.25 s),
  `vkWaitForFences -> 0`, readback map `-> 0`, `pixel-count EXIT
  nonblack=0 red=0 green=0 blue=0 white=0 of 4096`, teardown `-> 0`,
  `DONE`.
- Firmware: TA completes with valid MList/AList (`MLIST0 SP = 9`), PM
  context selection for 3D looks normal (no PM assertion), `Kick 3D`.
  Then `DM3 has locked up`, `RGX DM3 phase count=0x00000000`,
  `USC slots: 0 used by DM3`, `USC slots: 64 empty`, HWR skip/reset and
  `Recovery DM3 ... DM fully recovered`. The TQ-3D then locks up and is
  recovered the same way.
- **No BIF0 page fault and no MMU fault appear in this run.** The Round 92
  fault at GPU VA `0x80` is gone.
- The fence returned because the recovery completed the command, not
  because the 3D executed: the lockup/recovery records precede it.
- Framebuffer: all 4096 pixels black (`nonblack=0`), centre pixel
  `0 0 0 0`. No triangle.

Stream dump verification (`PVRSTREAM[3D]`, 352 bytes; the final dump line is
cut by interleaved stdout, so fields above payload 0x12c are unavailable):

```
regs+0x00 usc_pixel_output_ctrl = 0x00001ffc
regs+0x14 isp_bgobjdepth        = 0x3f800000
regs+0x18 isp_bgobjvals         = 0x000003ff
regs+0x20 isp_ctl               = 0x00033000
regs+0x24 event_pixel_pds_info  = 0x00000201
regs+0x28 event_pixel_pds_code  = 0x00000080
regs+0x30 event_pixel_pds_data  = 0x0000000000011980
regs+0x38 isp_scissor_base      = 0x00000080000b10c0
```

## 6. What is proven, deduced and unknown

**Proven (this round):** the firmware register layout (three independent
analyses plus parent anchors); the Mesa structure was inconsistent with it;
the corrected structure submits the intended values; with it, the BIF page
fault at 0x80 no longer occurs and the workload completes; the 3D still
locks up with zero USC slots and zero phase count.

**Deduced:** the Round 92 `0x80` fault came from the ISP scissor-base
register receiving Mesa's PDS code value, because after the correction the
scissor base is a valid device address and no fault occurs.

**Unknown / remaining blocker:** why the ISP does not start after the 3D
command is accepted. The Round 87 chain applies: PM handshake, PM
hardware-context selection, ISP state, PDS launch. No PM assertion was
seen; the `FUN_c0012d7c` return value and the ISP register state at fault
time are still not directly observable.

## 7. Restoration

The vendor module was restored (`6843bf0e...486d2c` on disk and at
`/root/pvrsrvkm.ko.orig`), the phone rebooted, and the loaded module
verified: `pvrsrvkm` 1261568, no `event_recorder` parameter,
`/proc/pvr/gpu00` present, `[drm] Initialized pvr 1.18.6267915`, Debian
boots normally. The fixed ICD remains installed (our driver), with the
previous ICD preserved at `/root/libvulkan_powervr_mesa.so.r92`.

## 8. Git and publication

- Mesa fork `Ahmed234567890/mesa-pvr-ge8322`, branch `ge8322-bringup`:
  commit `3ce91f4c9d3` pushed (`93e3ade35ff..3ce91f4c9d3`), remote ref
  verified with `git ls-remote`.
- DDK: no new changes this round.
- `pvr-ddk-reverse`: this document plus the Round 94 evidence.

## 9. Single next action

With the CMD3D ABI now correct, run one further authorized capture focused
on the ISP start: stream the recorder and `firmware_trace` to the host
while the triangle runs, and read `ISP_RENDER`, `ISP_CTL`, `ISP_STATUS`,
`PERF_3D_PHASE`, USC slots and PDS checksums from the HWR analysis (never
`debug_dump`). That evidence will decide between the PM handshake,
PM context selection and PDS launch hypotheses from Round 87.
