# Round 95 - ISP start analysis; pre-reset MISC capture; no proven fix yet

One controlled triangle diagnostic run was executed with the existing
audited kernel candidate and the firmware `MISC` trace group enabled.
No ISP phase started and no pixels were produced. No source change was
made because no defect was proven. The vendor module was restored.

## 1. Workers (real subagents)

| Worker | Session | Scope | Outcome |
|---|---|---|---|
| A | `ses_d7516a5f8ffeYxUoDdC5strUQ4` | ISP controller / firmware execution | Only ISP path requires `12d7c == 0` and `[FWCC+0x1c] != 0`; vector-4 MODE=3 is a PBE/ZLS completion path; TQ-3D fails without any PM involvement |
| B | `ses_d7516a5e0ffeHY68HcBaEtotLX` | pre-HWR register capture | Register dump is provably post-reset; FW performs the reset; MISC trace group has pre-reset HWR register checks; a host snapshot at fault time is impossible |
| C | `ses_d7516a5deffe9bMelW29zFEd84` | PDS launch configuration audit | PDS config valid in every defined field; no defect; TQ-3D shares the failure, so the cause is ISP start/PM, not PDS ABI |

Parent verification: the FW stores and MMR targets, the MISC register
values, the post-reset nature of the kernel dump, the PDS field decode and
the TQ-3D comparison were checked in the capture and sources.

## 2. ISP controller path (Worker A, parent-verified anchors)

- `FUN_c000e5a8` never writes MODE != 0. It clears `ISP_RENDER`
  (`c000e8ca`), restores ISP context (`e418`), then sets RESUME_EN
  (`c000efcc`).
- The only MODE=3 writes are in `FUN_c000fafc` (`c000fc76`, `c000ff06`),
  reachable only through the vector-4 interrupt handler
  (`0x9fc02600 -> c00073ac -> c00075cc`). Both MODE=3 paths acknowledge
  PBE/ZLS completion events (`EVENT_CLEAR` 0x8 / 0x4008), so they are
  continuation paths, not the first-phase trigger.
- The `12d7c` return decides the path: only return 0 reaches the ISP
  restore/RESUME block. Return 1 and 3 return early; return 2 returns 0
  without any ISP work.
- The TQ-3D handler (`FUN_c000f744`) never calls `12d7c` and touches no PM
  registers, yet locks up the same way - so the PM handshake cannot be the
  shared root cause.

## 3. PM context evidence (Round 95 capture)

The FW trace shows the PM selection for 3D completing without assertion:

```
T0-PM> Is TA: 0, finished: 0 on HW 0 (HWRTData = 0xc0038a80, MemCtx = 0xc0038040)
T0-PM> UFL-3D-Base: 0x000000fa0003f900 ... FL-3D-Base: 0x000000fa00053000 ...
T0-PM> ALIST0 SP = 2, MLIST0 SP = 9 (VCE 0xed9a6001, TE 0xed99b001, ALIST 0xed996001)
```

No `Unable to choose PM HW context` assertion appears. The `12d7c`
runtime return value is still not observable.

## 4. Pre-reset capture method and values

The kernel register dump is taken after the firmware-performed HWR reset
(proven from the reset timestamps and "HWR OK" state in the dump), so its
`ISP_RENDER/ISP_CTL/ISP_STATUS/PERF_3D` zeros are not fault-time values.
The firmware's own HWR register checks run before the reset and are
printed to the FW trace; enabling the `MISC` log group exposes them.

Round 95 run (`main,cleanup,pm,pow,hwr,misc`), values read pre-reset:

| Register | OldValue | CurrValue |
|---|---:|---:|
| 0x5038 ISP_PDS_CHECKSUM | 0x3fff77dc | 0x3fff77dc |
| 0x5040 ISP_TPF_CHECKSUM | 0 | 0 |
| 0x5048 | 0x53000000 | 0x53000000 |
| 0x5050 | 0 | 0 |
| 0x5068 | 0xffbbffea | 0xffbbffea |
| 0x5058 PBE_CHECKSUM | 0 | 0 |
| 0x40d8 | 0x10029 | 0x10029 |
| 0x6050-0x6070 | nonzero | unchanged |

OldValue equals CurrValue for every checked register: no ISP/PDS/PBE
state changed while the 3D job was pending. The HWR checks also report
`USC Slots ... USCSlotsUsedByDM=0` and `Extra Registers Check HWRNeeded=1`.
`ISP_RENDER`, `ISP_CTL`, `ISP_STATUS`, `PERF_3D_CYCLE` and
`VDM_CONTEXT_STORE_STATUS` are not in the FW check list, so they remain
unobserved pre-reset.

## 5. PDS_INFO interpretation (Worker C)

`event_pixel_pds_info = 0x201` decodes with `cr.xml` as
`const_size = 1` (16 B), `temp_stride = 0`, `usc_sr_size = 1` (64 B);
bits 15..31 are undefined. `EVENT_PIXEL_PDS_INFO` has no block-type field
(the block type belongs to the VDM control stream). The pixel event task
is skipped only when `const_size` or `usc_sr_size` is zero, so it is not
skipped here. Code `0x80` -> `0xDA00000080` (static carveout) and data
`0x11980` -> `0xDA00011980` (dynamic PDS region) are in range, aligned and
populated. `isp_ctl = 0x33000` decodes to `pipe_enable = 3`,
`sample_pos = 1`, `process_empty_tiles = 1`. TQ-3D ran with
`isp_ctl = 0x23000` and no PDS-state write and failed identically.

## 6. Hardware run

- Candidate `d9f855e2...180d3e` deployed by cold-boot swap (verified
  loaded, recorder present), `icdtest2` passed, `MISC` log group enabled.
- Exactly one triangle, with the host collector started first, recorder
  armed, `PVR_DUMP_STREAM=1`, and `PVR_3D_RAW`/`PVR_ZERO_3D_REGS`
  explicitly unset. `debug_dump` was never read.
- Userspace: `vkCreateDevice`, `vkQueueSubmit`, fence, map and teardown
  all returned 0; the harness reached `DONE`.
- Firmware: `Kick 3D`, then DM3 timeout/lockup, HWR reset and recovery;
  TQ-3D locks up and is recovered too. `PERF_3D_PHASE=0`, USC slots used
  by DM3 = 0, 64 empty.
- Readback: `nonblack=0 red=0 green=0 blue=0 white=0 of 4096`, centre
  pixel `0 0 0 0`. No pixels.
- The host kernel NULL-dereferenced again in
  `CheckGpuPowClkState -> regmap_read` after the dump (known secondary
  bug), and the phone watchdog-reset afterwards.

## 7. What is proven, deduced and unknown

**Proven:** the kernel dump is post-reset; the MISC register checks are
pre-reset; no PDS/PBE/ISP signature progress occurred; the PDS launch
fields are valid as defined; the TQ-3D failure does not involve PM.

**Deduced:** the failure is at or before the ISP's first phase; the
missing transition is between the 3D handler's ISP programming and ISP
execution, gated by `12d7c == 0` and `[FWCC+0x1c] != 0` (or by an
interrupt-driven MODE=3 path that is a completion path and did not run).

**Unknown:** the runtime `12d7c` return value, the `FWCC+0x1c` value,
whether `ISP_RENDER.RESUME_EN` was written and retained, and whether the
ISP hardware can start on RESUME_EN alone.

## 8. Source changes, builds

None. No Mesa or DDK change this round; no build was run. No new kernel
candidate was created.

## 9. Restoration

Vendor module `6843bf0e...486d2c` restored on disk and loaded (1261568,
no `event_recorder` parameter), `/proc/pvr/gpu00` present,
`[drm] Initialized pvr 1.18.6267915`, Debian boots normally.

## 10. Git and publication

- Mesa fork: no change this round (HEAD `3ce91f4c9d3`).
- DDK: no change this round.
- `pvr-ddk-reverse`: this document and the MISC evidence.

## 11. Single next action

Obtain `ISP_RENDER` (and `FWCC+0x1c`, if possible) at the moment of the
hang. With the firmware performing the reset and the host dump running
afterwards, the only host-side option is a bounded rolling pre-fault
sampler (kthread, power trylock, whitelisted registers, freeze on HWR
flags). It has a residual reset race that the source analysis could not
eliminate, so it requires a separate safety review and authorization
before it is built or deployed. If that is not accepted, a firmware-side
change would be needed, which is out of scope.
