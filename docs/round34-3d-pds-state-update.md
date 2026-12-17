# Round 34 - 3D PDS state-update block type

## 1. DDK encoding evidence (Phase A)

Confirmed from the firmware 3D handler listing:

```
c000e9ec: lw   $a3, 0x44($s7)    ; CMD3D + 0x34   (s7 = command)
c000e9f8: lw   $a0, 0x1780($a2)  ; read current MMR
c000ea08: andi16 $a0, $a0, 0x10  ; keep bit 4 only
c000ea0a: or16  $a0, $a3         ; OR in the command field
c000ea0c: sw   $a0, 0x1780($a2)  ; write back
```

- The field is `rogue_fwif_3d_regs.event_pixel_pds_info` at CMD3D+0x34
  (offset proven by the FW read; the name comes from the KMD stream order).
- Its value comes from `CR_EVENT_PIXEL_PDS_INFO`
  (`usc_sr_size` bits 9..14 in 16-byte units, `temp_stride` bits 5..8,
  `const_size` bits 0..4).
- The TA analogue: `CMDTA+0x28` (`VDMCTRL_PDS_STATE0`) is folded into the
  same MMR by the TA handler. It is packed by `pvr_csb_pack` with the
  PDS_STATE0 default block type `PDS_STATE_UPDATE = 1` (bits 29..31), so
  the TA value is `0x20000000 | sizes`.
- Whether MMR 0x1780 actually interprets bits 29..31 as a PDS block type is
  **not proven**: 0x1780 is a firmware-only register with no KM name.
  The lower `0x201` fields are unchanged by the proposed value, and the
  register receives the same encoding from both DM handlers, but no
  source states that the block type is required.

## 2. PVR_3D_RAW verification (Phase B) - a real bug found and fixed

The knob indexed `((uint32_t *)regs)[off]`, i.e. `off` was a **32-bit word
index**, so `PVR_3D_RAW=0x34=...` wrote to byte offset 0xD0, not 0x34. The
earlier raw-poke results (the 0x3c PDS-data poison and the 0x34 =
0x20000000 test) were therefore **invalid** and are retracted.

Fixed to use byte offsets (4-byte aligned, bounds checked) and to print the
final field:

```
PVR3DRAW: regs+0x34 = 0x20000201
PVR3DRAW: CMD3D+0x34 = 0x20000201
```

The normal value of CMD3D+0x34 before the override is `0x201`.

## 3. Controlled hardware experiment (Phase C)

One run on a fresh boot, real triangle workload, DDK tracepoints enabled,
only `PVR_3D_RAW=0x34=0x20000201` set. The override was confirmed at the
field before submission.

Observed:

- TA: `TA finished`, MList populated (`MLIST0 SP = 9`, VCE/TE/ALIST
  non-zero).
- 3D: `Kick 3D` then nothing; `DM3 timed out`, `RGX DM3 phase count=0`,
  `USC slots: 0 used by DM3`, `DM3 has locked up`, `Analysis DM3: Lockup`.
- Output: `nonblack=0`, center pixel 0 0 0 0.

## 4. Result: Case D - no observable change

The PDS block-type bit is **not** the missing condition (or is insufficient
on its own). No USC slot was allocated and the phase count stayed zero.

## 5. Root-cause classification

Still open. Established: the 3D wedge is independent of
- s3DRegs content (all-zero test),
- TA output validity (triangle MList OK),
- the PDS data address,
- the partition count,
- the PDS state block type.

The remaining candidate space is the 3D context / ISP initialization inside
the firmware: the handler calls `0x12368` (2x), `0xe418` (right before the
ISP start write), `0x50b0` (PDS launcher), `0x5344`, `0xac24`, `0xa28c`,
`0xdc70`, `0xdd5c`, `0xde34`, `0x3fe4`, `0x1c98`, `0x1e90`, `0x22b0`,
`0x2088` (trace). None of these has been identified yet.

## 6. Best Round 35 experiment

Statically resolve the highest-value calls of the 3D handler, in this
order: `0xe418` (called immediately before the ISP start write with
`s0+0xc` where `s0` derives from the FW memory context), then `0x12368`
(twice), then `0x5344`. Identify which one programs the USC/ISP launch
state, and compare the values it uses with the state Mesa provides.

No further arbitrary PDS values should be tried.

## 7. Artifacts

- Raw logs: `persist/logs/phone/round34/exp-pds34/`.
- Mesa: PVR_3D_RAW byte-offset fix.
