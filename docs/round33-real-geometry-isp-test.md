# Round 33 - real-geometry test: the TA-output hypothesis is eliminated

## 1. Workload

`vk-triangle` in its default (non-clear) mode: a real graphics pipeline
with a vertex shader and a fragment shader (`tri.vert.spv`,
`tri.frag.spv`), `VK_PRIMITIVE_TOPOLOGY_TRIANGLE_LIST`, viewport/scissor
64x64, and `vkCmdDraw(cmd, 3, 1, 0, 0)` recorded inside the render pass.
The vertex shader generates positions (no vertex buffer), so the TA
performs genuine vertex shading, primitive assembly and tiling, and the
fragment phase shades the covered pixels.

Expected output: the triangle covering part of the 64x64 target. The
harness counts non-black pixels and prints `TRIANGLE RENDERED` when more
than 500 pixels are non-black.

Observed: `pixels: nonblack=0 ... NO TRIANGLE`, center pixel 0 0 0 0 -
the output buffer stayed empty.

## 2. Capture

One run on a fresh boot, DDK tracepoints (`rogue/*`, `pvr_fence/*`)
enabled, MList checker enabled (`apphint/CheckMList=Y`), firmware trace
and HWR records collected afterwards. HWPerf is not enabled, so the
HWPerf-backed events (`job_enqueue`, `sched_switch`, `ufo_*`,
`firmware_activity`) are unavailable by construction and are not
interpreted as absent hardware events.

Raw logs: `persist/logs/phone/round33/exp-tri1/`.

## 3. Timeline (FW trace records, same run)

| Order | Record |
|---|---|
| 1 | `UFO PR-Check [0xc023b008] is 0 requires >= 1` (initial) |
| 2 | `MLIST0 is empty` (before the TA) |
| 3 | `Kick TA: FWCtx 0xc02394c0 @ 24, First kick:1, Last kick:1` |
| 4 | `TA finished` |
| 5 | `MLIST0 SP = 9 (VCE 0xef2bc001, TE 0xef2b1001, ALIST 0xef2ac001)` |
| 6 | `UFO Update [0xc023b008] = 1` (TA PR fence) |
| 7 | `UFO Update [0xc029d000] = 0x519` (GEOM app fence - normal) |
| 8 | `UFO PR-Check [0xc023b008] is 1 requires >= 1` (passes) |
| 9 | `MLIST0 OK` |
| 10 | `Kick 3D: FWCtx 0xc0239568 @ 392, Partial render:0` |
| 11 | *(no `3D finished`, no ISP progress)* |
| 12 | `DM3 timed out; USC slots 0 used by DM3; 64 empty; DM3 has locked up` |
| 13 | `Analysis DM3: Lockup FWCtx 0xc0239568` |
| 14 | `Recovery DM3 ... UFO Update [0xc029d008] = 0x519` (FRAG app fence - recovery) |
| 15 | `Kick 3D TQ: FWCtx 0xc02390c0 @ 0` |
| 16 | `DM3 timed out ... Recovery DM3 ... UFO Update [0xc029d010] = 0x519` (TQ-3D app fence - recovery) |

Host tracepoints confirm the submission (`rogue/fence_update` for
`cmd=TA`, `cmd=3D`, `cmd=TQ-3D`) and the fence addresses
(ctx 3 = 0xc029d001/GEOM, ctx 4 = 0xc029d009/FRAG, ctx 5 = 0xc029d011/TQ-3D)
which match the FW UFO words (0xc029d000, 0xc029d008, 0xc029d010).

## 4. TA / MList findings

For the triangle the MList checker reports a populated list
(`MLIST0 SP = 9`, `MLIST0 OK`, non-zero VCE/TE/ALIST bases). The TA
therefore generated real tiling output for real geometry (a clear-only
render legitimately leaves it empty - that case is not evidence of
failure).

The MList checker examines MLIST0, the parameter list for HW context 0,
i.e. the TA output consumed by the 3D phase. A non-empty, `OK` result
means the parameter list is valid for this render.

## 5. ISP / PDS / PBE signatures and USC allocation

- `USC slots: 0 used by DM2 / DM3 / DM4`, `64 empty`.
- HWR checks on DM3: Fast CRC HWRNeeded=1, USC Slots HWRNeeded=1
  (USCSlotsUsedByDM=0), Extra Registers HWRNeeded=1.
- ISP/PDS/PBE checksum registers unchanged (round 29 values: all zero).
- DM3 phase count 0 (round 29).

## 6. HWR and UFO completion evidence

- No `3D finished` record.
- The FRAG and TQ-3D app fences are written inside `Recovery DM3` blocks,
  i.e. by the watchdog recovery, not by normal 3D completion.
- The fence wait returns only after recovery.

## 7. Did the TA-output hypothesis survive?

No. Case A of the round plan: the triangle produced a non-empty, valid
MList (`MLIST0 OK`) and the ISP still wedged with zero USC slots and no
phase progress. Combined with the TQ-3D context (which does not consume TA
output) failing identically in round 32, the evidence now points to an
independent 3D initialization / PDS-execution problem rather than invalid
TA tiling output.

## 8. 3D PDS hypothesis (static)

The FW 3D handler folds `CMD3D+0x34` into MMR 0x1780 exactly the way the TA
handler folds `CMDTA+0x28` into it:

- TA (working): value `0x20000000` + sizes - a PDS_STATE0-style word whose
  block-type field (bits 29..31) is PDS_STATE_UPDATE = 1.
- 3D (failing): our `pds_info` = `0x201` (const_size=1, sr_size=1) with
  block-type 0.

So the 3D currently feeds MMR 0x1780 a word without a valid PDS block type,
while the TA feeds a valid one. This is the strongest remaining static
candidate for the first-PDS-launch failure, but it is not yet proven that
0x1780 requires the block type in this path.

## 9. Best Round 34 investigation

One controlled experiment on a fresh boot:
`PVR_3D_RAW=0x34=0x20000201` (the same PDS information with the
PDS_STATE_UPDATE block type set), keeping everything else unchanged, and
capture the same combined trace. If USC slots become non-zero or the phase
count moves, the 3D PDS state word is the root cause and the fix is in the
command construction.

If that fails, the next step is the instrumented pvrsrvkm from round 31.
