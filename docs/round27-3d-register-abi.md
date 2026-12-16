# Round 27 - GE8322 3D DM ABI investigation

## 1. Context

TA hang fixed in round 26 (`f1263ed1397`, PDS control 0x9300 at CMDTA+0x30).
This round investigated the remaining 3D DM lockup.

## 2. Authoritative CMD3D size - three independent sources agree

1. **Firmware alignment-check table** (`rgx.fw`, u32 array at file offset
   0x174f0). The sequence reads:
   `... 72, 16, 352, 16, 160, 8, 48, 8, 56, ...` for
   `CMDTA(72, sGeomRegs@16), CMD3D(352, s3DRegs@16),
   CMDTRANSFER(160, sTransRegs@8), CMD_COMPUTE(48, sCDMRegs@8),
   FREELIST(56, ...)`. So `sizeof(CMD3D) = 352 = 0x160` and
   `offsetof(CMD3D, s3DRegs) = 16`.
2. **Firmware 3D handler** (`FUN_c000e5a8`): it reads flags at
   `CMD3D+0x150` (`s7+0x160`, s7 = command pointer, CMD3D = s7+0x10) and the
   last command fields up to `CMD3D+0x154`, i.e. the structure ends at 0x160.
3. **Vendor userspace server** (`libsrv_um.so`, DDG 1.18): `mov.w r0, #0x160`
   is stored as the 3D command size (0x41a26, 0x41e94) next to the 0x48 (72)
   TA size, and the CMD3D fill code stores the render flags at `[r4+0x150]`
   (0x425ac..0x42658).

Mesa's `struct rogue_fwif_cmd_3d` is **488 bytes**: `s3DRegs` is 448 bytes and
the flags are at +0x1D0. The layout is wrong.

## 3. Firmware CMD3D field map (from the 3D handler)

Offsets are relative to `s3DRegs` (CMD3D+0x10). Recovered by def-use analysis
of `FUN_c000e5a8` in `rgx_fw.micro.dis.S`; the right column is the MMR the
field is programmed into (all offsets 0xcf800000 + value).

| regs off | width | MMR / use |
|---:|---:|---|
| 0x010 | u32 | 0x4070 |
| 0x014 | u32 | 0x4078 |
| 0x018 | u32 | 0x4080 |
| 0x01c | u32 | 0x4088 |
| 0x020 | u32 | 0x4090 (bits 3..20 extracted for 0xfd8) |
| 0x024 | u32 | 0xf80 |
| 0x028 | u32 | 0xf88 |
| 0x02c | u32 | 0xf30 |
| 0x030 | u32 | 0xf38 |
| 0x034 | u32 | OR into 0x1780 (bit 0x10 preserved) |
| 0x038 | u32 | 0x628, 0xfc8 |
| 0x03c | u32 | tested for zero (branch) |
| 0x040 | u32 | 0x620 |
| 0x044 | u32 | 0x620 |
| 0x048 | u64 | 0xfb0 |
| 0x050 | u64 | 0xfb8 |
| 0x058 | u64 | 0xfc0 |
| 0x060 | u64 | 0xf48 |
| 0x068 | u64 | 0xf50 and 0xf58 |
| 0x070 | u64 | 0xf60 and 0xf68 |
| 0x078..0x0f7 | 16 x u64 | PBE state: 0x1510+i*8 and 0x1550+i*8 |
| 0x0f8 | u64 | 0x1790 (high word forced to 2) |
| 0x100 | u64 | stack -> 0x6a0 |
| 0x108 | u64 | stack -> 0x6a8 |
| 0x110 | u64 | stack -> 0x6b8 |
| 0x118 | u64 | stack |
| 0x120 | u64 | stack |
| 0x130 | u64 | stack (compared with 0x100) |
| 0x134 | u32 | compared with 0x104, retried until equal |
| 0x138 | u32 | compared with 0x108 |
| 0x13c | u32 | compared with 0x10c |
| 0x140 | u64 | stack |
| 0x150 | u32 | **flags** (CMD3D+0x150) |
| 0x154 | u64 | arithmetic (zls/sls stride area) |

Notable: the PBE array is 8 x 2 u64 starting at regs+0x78, the border colour
table follows at regs+0xf8, and `pds_bgnd` starts at regs+0x100. The compare
at 0x104..0x10c vs 0x134..0x13c retries forever when unequal - a layout
mismatch there is an immediate FW-side hang.

## 4. Hardware experiment: 3D lockup is independent of s3DRegs content

Knob `PVR_ZERO_3D_REGS=1` zeroes `s3DRegs` after KMD stream parsing
(`pvr_arch_srv_job_render.c`). Fresh boot, clear-only workload:

- Fence completes (after HWR).
- `Number of HWR: TA(0/0+0), 3D(2/2+0)` - two 3D lockups, TA clean.
- FW trace: `Kick 3D: FWCtx ... Partial render:0` then `DM3 timed out`,
  `USC slots: 0 used by DM3`, `DM3 has locked up`.
- Output buffer black.

Same result as with real register values. So the 3D wedge is not caused by
the content of s3DRegs alone (though the layout is still wrong and will have
to be fixed), it happens before any USC program is launched.

## 5. Working TA sequence (for contrast)

With the TA fixed, the FW trace of the same run shows the complete chain:

```
Kick TA: FWCtx 0xc00384c0 @ 24 ... First kick:1, Last kick:1
TA finished
UFO Update: [0xc003a008] = 0x00000001
UFO PR-Check: [0xc003a008] is 0x1 requires >= 0x1   (passes)
RTD: TA RTData 0xc0038a80 finished on HW context 0
Kick 3D: FWCtx 0xc0038568 @ 472 ...
```

The 3D never produces an equivalent "3D finished" / UFO update.

## 6. HWR register checks (from the fully enabled FW trace)

With every log group enabled, the HWR's "Extra Registers Check" shows which
registers it samples:

- PDS area: 0x5038, 0x5040, 0x5048, 0x5050, 0x5058, 0x5068 - all stuck at 0.
- ISP: 0x40d8 = 0x10001 (unchanged).
- 0x6050 = 0x22, 0x6058 = 0xe, 0x6060 = 0xa0, 0x6068 = 0xc - changed once,
  then frozen.

USC slots used by DM3 = 0 in every check. The PDS registers never leave 0,
so the 3D's PDS engine never starts.

## 7. Status and next steps

- Proven: CMD3D layout mismatch (488 vs 352, flags 0x1d0 vs 0x150, PBE 8x3@0x98
  vs 8x2@0x78).
- Proven: 3D hang is independent of s3DRegs values.
- Open: what starts the 3D's first PDS. Candidates: the 3D context state
  (kernel-provided ISP store array), the 3D's context-switch program in the
  firmware, or a CMD3D field outside s3DRegs (flags/strides).
- Next: fully reconstruct s3DRegs from the table in section 3, then probe the
  PDS launch by poisoning `event_pixel_pds_data` (MMU fault = PDS fetch
  reached; silent hang = PDS never launched).

## 8. Artifacts

- Phone logs: `persist/logs/phone/round26/exp-3dzero` (dump + trace) and
  `exp-fulltrace` (all log groups enabled).
- Mesa knobs: `PVR_ZERO_3D_REGS`, `PVR_TA_PDS_CTRL`, `PVR_MARK_PDS_CODE`,
  `PVR_MARK_PDS_DATA`, `PVR_MARK_BORDER`, `PVR_DUMP_CTX_STATE`.

## 9. Additional probes (same round, later boots)

- `PVR_3D_RAW=0x3c=0x44444000` (poison `event_pixel_pds_data`): no MMU fault
  at the marker, 3D still locks up. The 3D never dereferences our PDS data
  field - the PDS never launches.
- `PVR_3D_RAW=0x34=0x20000000` (PDS_STATE_UPDATE block type, the value the
  working TA resume uses): 3D still locks up (HWR 7 -> 9).
- `PVR_KICK_TA_ONLY=1`: the TA does not lock up at all (TA HWR stays 0).
  The fence times out because the fragment phase - which owns the app
  fence - is not kicked. Confirms the 3D DM is the only remaining GPU
  blocker.
- Logs: `persist/logs/phone/round27/` (exp-3dzero, exp-fulltrace,
  exp-3dpdsmark, exp-3d34, exp-verify-taonly).
- Knob added: `PVR_3D_RAW=off=val,...` pokes raw u32 values into s3DRegs.

