# TA bring-up experiments (GE8322, DDK 1.18, Mesa pvr)

Runtime experiments on the SM-A032F (SC9863A) running Debian from SD.
Knobs live in Mesa `ge8322-bringup`: PVR_ZERO_TA_REGS, PVR_KEEP_TA_REG,
PVR_STREAM_PATTERN, PVR_MARK_STREAM_OFFS, PVR_ZERO_STREAM_TAIL,
PVR_MARK_VDM_STREAM, PVR_ZERO_TA_PDS.

## Results (clear-only render, vk-triangle)

- All six TA register values in the DM command zeroed -> job COMPLETES.
- Keeping vdm_ctrl_stream_base nonzero -> HANG, for ANY stream content
  (normal stream, terminate 0xC0000000, all zeros).
- Keeping tpu_border_colour_table nonzero (stream zero) -> HANG.
- Keeping ppp_ctrl / te_psg / vdm_context_resume_task0_size alone -> completes.
- vdm_context_resume_task0_size zeroed (PVR_ZERO_TA_PDS) -> still HANG.
- Store+resume context tasks skipped (PVR_SKIP_CTX_PROGS + PVR_SKIP_RESUME)
  -> still HANG.
- STREAM_LINK pattern (0x80000000, 0x44444000) -> job COMPLETES. Whether the
  TA followed the link and took an MMU fault (HWR then signals the fence),
  or the link simply ended the stream, is not yet confirmed - no dmesg fault
  line for 0x44444000 was observed.
- Markers placed at stream offsets 0x44..0xa8 are never dereferenced (no
  MMU fault), i.e. the FW does not consume those offsets as pointers.
- Zeroing the unused stream tail does NOT fix the hang.

## Interpretation

The TA responds differently to different stream contents (link completes,
terminate hangs), so stream parsing cannot be ruled out. Two competing
hypotheses:
1. The terminate block encoding differs on this DDK generation, so the TA
   waits for more stream data after our terminate.
2. The TA finishes but the fence-update path never runs (the link case
   might bypass it via an HWR-triggered abort).

## ROUND 26 - the bisection table is measuring HWR recovery, not success

Measured on the phone with `PVR_ZERO_TA_REGS=1` (the configuration that used
to "complete"): the fence completes, but the HWR counters advance
(TA 33->34, 3D 35->36) and the clear colour never reaches the buffer.
=> every "completes" entry above is a hardware-recovery-forced fence, not a
TA completion. The TA has not completed a single job; the table only
distinguishes "HWR fires quickly" (invalid/zero pointers -> immediate fault)
from "HWR fires late" (silent wedge on a valid stream).

The HWR check log also reports `USC Slots result ... USCSlotsUsedByDM=0`
for DM2/TA: the TA never launched any USC (PDS) program.

New probe knobs (commit a77c88f30a1): PVR_MARK_PDS_CODE, PVR_MARK_PDS_DATA,
PVR_MARK_BORDER (poison addresses with an unmapped marker to prove whether a
given engine fetch happens) and PVR_DUMP_CTX_STATE (dump the VDM/TA context
state buffers at context destroy).
