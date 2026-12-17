# Round 32 - GEOM-to-FRAG completion path

## 1. Tracepoint definitions and semantics

From tracefs `format` files and the DDK 1.18 source:

| Event | Fields | Emitter | Context | What it proves |
|---|---|---|---|---|
| `rogue/create_fw_context` | comm, dm, gpu_id, ctx_id | rgxfwutils.c FWCommonContextAllocate | process | a FW context was created for a DM |
| `rogue/fence_check`, `fence_update` | comm, cmd, dm, ctx_id, offset, sync_fwaddr, sync_value | rgxccb.c (CCB helper) | process | a kick entered the CCB with a UFO check/update |
| `rogue/ufo_check_*`, `ufo_pr_check_*`, `ufo_update` | timestamp, ctx_id, int/ext id, fwaddr, value, required | pvr_gputrace.c `_GpuTraceUfo` | FW-trace consumer | the host parsed a HWPerf UFO record |
| `rogue/sched_switch`, `job_enqueue`, `firmware_activity` | see formats | pvr_gputrace.c | HWPerf consumer | scheduler/FW activity from HWPerf |
| `pvr_fence/create`, `enable_signaling`, `signal_fence`, `release`, `context_*` | timeline, ctx, val, refs, fwaddr, enqueue, status | pvr_fence.c | process / workqueue | dma-fence lifecycle |

Important: all `rogue/*` events except `create_fw_context` and the CCB
`fence_check/update` are emitted by the **HWPerf consumer**
(`pvr_gputrace.c`), so they only appear when HWPerf is enabled and
consumed. Our driver does not enable HWPerf, which is why the capture
contains no `job_enqueue`, `sched_switch`, `ufo_*` or `firmware_activity`
events.

`pvr_fence_signal_fence` is emitted by
`pvr_fence_context_signal_fences()` when the dma-fence is signalled. It is
the same tracepoint for normal completion and for HWR-forced UFO updates -
it does not by itself distinguish them.

## 2. Chronological capture (combined run, exp-gf2)

Host tracepoint timestamps in seconds; FW trace records in microseconds
(same boot). UFO sync word = tracepoint fwaddr with the low flag bits
cleared (verified by matching values).

| Host time | FW trace | Event | Path |
|---|---:|---|---|
| 617.2597 | - | contexts created: TQ_3D, CDM, CDM, 3D, TA | - |
| 617.2701 | - | GEOM fence (0xc029d019) and FRAG fence (0xc029d021) created | - |
| 617.2702 | - | `fence_check/update` cmd=TA offset=144 and cmd=3D offset=792, sync 0xc023b008=0x519 | submission |
| - | Kick TA (FWCtx 0xc02394c0, first/last) | TA kicked | FW |
| - | TA finished | TA completed | FW |
| - | UFO Update [0xc029d000] = 0x519 | GEOM fence written | FW normal |
| 617.2720 | - | GEOM fence signalled (2 ms after submit) | **normal** |
| - | PR-Check [0xc023b008] is 1 >= 1 (passes) | 3D allowed to start | FW |
| - | Kick 3D (FWCtx 0xc0239568 @392, partial render 0) | 3D kicked | FW |
| - | *(nothing - no 3D progress records)* | 3D never completes | - |
| - | DM3 timed out; USC slots 0 used by DM3; 64 empty; DM3 locked up | HWR | FW |
| - | Analysis DM3: Lockup FWCtx 0xc0239568, skip | HWR | FW |
| - | Begin/Finished hardware reset (HWR Counter=3) | reset | FW |
| 617.3553 | UFO Update [0xc029d008] = 0x519 | FRAG fence written by recovery | **recovery** |
| - | Recovery DM3 (TQ ctx 0xc02390c0) | - | FW |
| 617.4288 | UFO Update [0xc029d028] = 0x519 | TQ-3D fence written by recovery | **recovery** |

## 3. Job and fence correlation

All three fences (GEOM ctx=7, FRAG ctx=8, TQ-3D ctx=9) are created within
the same 4 ms window, all with sync_value 0x519, i.e. one application
submission. The FW trace UFO updates match the tracepoint addresses after
masking the low flag bits, so each host fence event is attributable to a
specific FW UFO write:

- GEOM: FW write right after `TA finished` -> normal.
- FRAG: FW write during `Recovery DM3` -> recovery.
- TQ-3D: FW write during the second `Recovery DM3` -> recovery.

## 4. Normal completion vs recovery path

- Normal path: DM hardware completes -> FW sees the completion event ->
  FW updates the UFO -> host `pvr_fence_context_signal_fences()` ->
  `pvr_fence_signal_fence`.
- Recovery path: HWR declares the DM locked up -> FW resets the GPU and
  force-updates the UFO -> the same host signal path runs.

The GEOM fence shows the first; the FRAG and TQ-3D fences show the second
(the FW trace shows their UFO writes inside the recovery records, and they
arrive 85 ms / 155 ms after submit versus 2 ms for GEOM).

## 5. Earliest missing observable event

Expected: `Kick 3D` -> 3D execution -> `3D finished` (FW MAIN trace) ->
UFO update -> FRAG fence signalled normally.

Observed: `Kick 3D` -> nothing -> HWR.

The first missing event is any 3D execution progress record. Note this is
a genuine absence in the FW trace (the FW logs a `3D finished` record on
completion - the TA's `TA finished` analogue), not merely a tracepoint
selection gap.

## 6. Firmware correlation

- TA: complete (`TA finished`, PR fence written, PR check passes).
- 3D: HWR reports `USC slots: 0 used by DM3` and `64 empty` (the USC has
  64 slots and not one was allocated), ISP/PDS/PBE signatures stay 0, and
  the DM3 phase counter is 0 (round 29).
- The TQ-3D context - a separate context that does not consume TA output -
  fails with the same signature.

## 7. Classification and confidence

- A (FRAG never submitted): **ruled out** - `fence_update cmd=3D` shows
  the command entered the CCB, and the FW logged `Kick 3D`.
- B (submitted, FW never processes): **ruled out** - the FW programs ISP
  registers from the command (`ISP_CTL = 0x23000`, round 28/29).
- C (FW processes but ISP/PDS execution does not begin): **best
  supported** - all three hardware signature groups stay zero and no USC
  slot is ever allocated.
- D/E cannot be separated by the tracepoints alone (HWPerf is off), but
  both require execution to have started, which the signatures contradict.

Hypothesis B (invalid TA tiling output) is additionally weakened by the
TQ-3D failure: that context does not consume TA output, yet wedges
identically.

Confidence: C, high for "not A/B", moderate-high for C over D/E.

## 8. Best Round 33 experiment

Since the kernel-module rebuild is blocked, the highest-value remaining
userspace experiment is to run a workload with real geometry (the
triangle) and capture the same combined trace. If the TA produces
primitives (MList non-empty) and the 3D still locks up with zero USC slots,
the TA-output hypothesis is effectively dead and the remaining search
space is the 3D PDS/ISP initialization - which then requires the
instrumented pvrsrvkm from round 31's plan.

## 9. Artifacts

- Raw captures: `persist/logs/phone/round32/exp-gf2/` (trace.txt,
  ftrace.txt, run.log).
