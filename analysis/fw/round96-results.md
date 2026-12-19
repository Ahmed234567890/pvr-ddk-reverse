# Round 96 - pre-HWR ISP/FWCC capture safety audit; MMIO sampler rejected, shared-memory-only capture safe in principle

Static investigation and safety review only: no kernel module was built,
deployed or loaded, no GPU workload was run, and no source was changed.
The phone was left untouched in its known-good state (vendor module
`6843bf0e...486d2c` loaded, `/proc/pvr/gpu00` present, ICD `82a13d65...`).

## 1. Workers (real subagents)

| Worker | Session | Scope | Outcome |
|---|---|---|---|
| A | `ses_d74e3139affeRGcIwnFEULWaKH` | HWR/firmware reset timing | Reset is FW-autonomous; lockup-declared -> reset 33-71 us; trace `HWRNeeded=1` gives 29-63 ms lead; only host-consumed HWR command is FWCCB CMD 106 emitted after recovery |
| B | `ses_d74e3135effeJ0T5zxIXst9Amn` | kernel sampler safety audit | **NOT SAFE** for a pre-reset MMIO sampler: the power mutex does not serialise against FW HWR; a stalled `readl` during reset holds it forever and wedges recovery/power/shutdown |
| C | `ses_d74e3135cffeeMGLZOBYiq6H9O` | FWCC+0x1c and capture feasibility | FWCC = `RGXFWIF_FWCOMMONCONTEXT`; +0x1c = `ui32FWComCtxFlags` (FW-owned resume flags); it lives in host-mappable system RAM reachable via the context memdesc; **SAFE TO IMPLEMENT** shared-memory-only capture; cannot recover `12d7c` return or live ISP MMIO |

Parent verification: verified A's CRTimer/reset numbers and reset/Cmd106
disassembly anchors, B's lock/readl/workqueue/watchdog/dump anchors, and
C's pahole layouts, ownership grep and list/memdesc source anchors (see
`analysis/round96/smem_evidence.txt`).

## 2. HWR timing and host-visible windows (Worker A, parent-verified)

Firmware facts:
- The FW HWR worker `FUN_c000b6e4` performs the GPU reset itself through
  `FUN_c00015b0`: writes `0x039ffc3d` / `0xffeffe00` to `RGX_CR_SOFT_RESET`
  (low word sets bit 11 `RGX_CR_SOFT_RESET_ISP_EN`), then writes 0.
- The only host-consumed HWR signal, FWCCB `RGXFWIF_FWCCB_CMD_DEBUG_DUMP`
  (106 = `0x2abc006a`), is posted by the HWR worker after recovery
  (`c000be9a`, `c000c17c`, increments `HWRINFOBUF.ui32DDReqCount` @ 0x888);
  the header describes it as "requested to the host after recovery".
- `RGX_HWRINFO` fields (`ui64CRTimer`, reset start/finish) are populated
  after the reset; `RGXUpdateHealthStatus` ignores the HWR state bits.

Measured from the Round 95 capture (CRTimer ticks; 1 tick = 256 cycles):

| Event | Lockup 1 (256 MHz) | Lockup 2 (550 MHz) |
|---|---:|---:|
| Job kick | 948 | - |
| First conclusive `HWRNeeded=1` (trace) | 94937 | 95711 |
| `DM3 has locked up` | 157643 | 158475 |
| `Begin hardware reset` | 157714 | 158547 |
| `Finished hardware reset` | 157762 | 158600 |
| Conclusive `HWRNeeded=1` -> reset | 62.78 ms | 29.25 ms |
| Lockup declared -> reset | 71 us | 33.5 us |
| `PreResetTimeInCycles` / `HWResetTimeInCycles` | 59 / 44 ticks | - |

Parent corrections to Worker A's table: the first conclusive
`HWRNeeded=1` timestamps are 94937 and 95711 (not 94861/95617); all
durations and conclusions are unchanged.

Host-observable channels:
- FW trace ring: pre-reset entries, host-readable from shared memory
  without power lock (`/proc/pvr/gpu00/firmware_trace`).
- `RGXFWIF_SYSDATA.ui32HWRStateFlags` @ 0xDE8 and HWRINFO buffer: shared
  memory, no host consumer reacts to them.
- FWCCB debug dump: after recovery only (dump is post-reset).

## 3. MMIO sampler safety (Worker B, parent-verified)

Verdict: **NOT SAFE** (decision B) for any pre-reset MMIO sampler.

- `PVRSRVPowerTryLock` = `mutex_trylock` + system power state check only;
  it does not check device power, FW HWR state, or FW island gating.
- The FW asserts/deasserts `SOFT_RESET` (including ISP_EN) on its own; it
  never takes the host power mutex, so the lock cannot exclude the reset
  window or APM/RD power-island gating (both enabled by default).
- `OSReadHWReg32` is a raw `readl` with no timeout and no exception fixup.
  If a read stalls or aborts during reset: (a) abort in process context
  oopses while holding the non-recursive mutex (mutexes are not robust),
  (b) a stalled load pins the kthread and the mutex forever.
- While stuck, the MISR workqueue blocks on the power lock (HWR freelist
  reconstruction feedback -> `RGXScheduleCommand` blocking lock, FWCCB
  debug dump path), power transitions/suspend/shutdown block, and a trylock
  loop can even starve blocked waiters. Recovery cannot be guaranteed.
- The 4 s host watchdog is far too slow; the MISR is single-threaded and
  unsuitable; an early trace trigger (29-63 ms lead) reduces but cannot
  eliminate the race because the sampler cannot guarantee stopping before
  the FW reset begins and the FW may also gate islands while sampling.
- Nuance: the DDK's "access while GPU down can lock up the SoC" warning is
  in the `SUPPORT_AUTOVZ` guest path; the native-path hazard is deduced
  from the reset/APB/readl behaviour and remains unmeasured on this SoC.

Extension of the existing post-recovery dump (`RGXDumpRGXRegisters`) with
the four missing checksum/signature registers is mechanically safe (already
power-locked and power-state-checked) but runs after recovery and is low
value; it is not the pre-reset capture needed.

## 4. FWCC+0x1c identity and shared-memory capture feasibility (Worker C, parent-verified)

- FWCC is `RGXFWIF_FWCOMMONCONTEXT` (0xA8 bytes; `rgx_fwif_km.h:805-851`).
  Verified layout (pahole on the built module, matching the FW):
  `psCCBCtl`@0, `psCCB`@4, `sCCBMetaDMAAddr`@8 (16 bytes), `psContextState`
  @0x18, **`ui32FWComCtxFlags`@0x1c**, `i32Priority`@0x20,
  `ui32PrioritySeqNum`@0x24, `psFWMemContext`@0x88, context ID@0x8c, PID@0x90.
  TA/3D FWCtx in the capture are 0xA8 apart.
- `+0x1c` is `ui32FWComCtxFlags`, the per-context resume flag word:
  `NEED_RESUME=0x1`, low-byte mask 0xFF, `TDM_HEADER_STALE=0x100`,
  `LAST_KICK_SECURE=0x200`. It is FW-owned: the DDK never writes the field;
  the FW reads the low byte at `c000e734` and `c000eb88` and treats nonzero
  as "restore/resume needed" (leading to `FUN_c000e418` and RESUME_EN).
  `lbu` + branch to `c000efaa` confirmed in disassembly.
- The HWR worker does not write +0x1c; the object survives HWR, but the
  post-HWR recovery re-kick runs `FUN_c000e5a8` which can clear the byte,
  so a post-recovery read is unreliable. A pre-reset sample is needed.
- Host access path: the FWCC is one `DevmemFwAllocate` allocation in the
  firmware main heap (system RAM), with a temporary CPU mapping at setup
  that is released; no persistent host pointer exists. It is reachable
  only by walking `psDevInfo->sCommonCtxtListHead` under
  `hCommonCtxtListLock` to the `RGX_SERVER_COMMON_CONTEXT` and calling
  `DevmemAcquireCpuVirtAddr(psFWCommonContextMemDesc)`. That is ordinary
  DRAM with an uncached CPU mapping; a 32-bit aligned load is atomic and
  there is no MMIO/reset-stall hazard. The map call is sleeping (memdesc
  lock), so it must run in process context, not under the power lock.
- Related host-visible shared-memory points: `RGXFWIF_SYSDATA`
  `ui32HWRStateFlags`@0xDE8, `RGX_HWRINFO` fields, and the FW trace ring
  (`RGXDumpFirmwareTrace` reads shared memory only, no power lock).
- Not observable from shared memory: the `FUN_c0012d7c` return code (a
  CPU register in FW, not stored as an encoding) and live ISP/ISP_RENDER
  MMIO state.

## 5. Decision

- **B - NOT SAFE** for a pre-reset MMIO register sampler (kthread,
  power trylock, whitelisted ISP registers, freeze on HWR flags). Rejected.
- **A - SAFE TO IMPLEMENT** for a bounded **shared-memory-only** capture:
  no MMIO, no power lock, no firmware ownership change. It is decisive for
  the `[FWCC+0x1c] == 0` gate and also captures the saved 3D context state
  (flags + `au3DReg_ISP_STORE` words) and HWR state/timing, correlated
  with the FW trace.
- Residual limits: read cannot recover `12d7c` return, cannot observe live
  ISP_RENDER/ISP_CTL/ISP_STATUS or confirm RESUME_EN retention; FW cache
  freshness is deduced (write-through on MIPS MMU), multi-word snapshots
  are non-atomic, and sampling is best-effort around event timing.

## 6. Minimal bounded design for Round 97 (not implemented, requires separate explicit authorization)

1. **Optional sampler kthread** (module parameter, default off; freezable,
   stopped before deinit; no allocation/logging in loop; no power lock, no
   MMIO):
   - every 0.25-1 ms, only while `PVRSRVIsDevicePowered()`;
   - read `SysData.ui32HWRStateFlags`@0xDE8 with `READ_ONCE`; freeze on
     `RESET_IN_PROGRESS|GENERAL_LOCKUP|FW_FAULT|RESTART_REQUESTED`
     (safety does not depend on the freeze - plain memory reads are safe);
   - walk `sCommonCtxtListHead` under the common-context list read lock
     (skip on contention), `DevmemAcquireCpuVirtAddr` on
     `psFWCommonContextMemDesc`, read `+0x1c` flags, `+0x8c` ctx ID,
     `+0x90` PID; release; for 3D also read `psContextStateMemDesc`
     `+0x8` flags and `+0xc..0x24` `au3DReg_ISP_STORE`;
   - store {OSClockns64, HWR state word, KCCB wr/rd, per-context values}
     into a fixed preallocated ring (seqlock, bounded count, separate frozen
     snapshot), exposed by a one-page sysfs/compact readout and fed by
     `tools/round92-collector.sh`.
2. **Recorder extension (optional, no mapping):** add TA/3D context FW
   addresses to `RGX_EVENT_RECORD` at the existing kick hooks and record
   HWR state; make the ring rolling with a frozen flag. Do not read
   context flags in the power-locked hot path.
3. **Audit at implementation time:** list-lock kind/order versus
   `DevmemAcquireCpuVirtAddr`, read barriers, teardown ordering, bounded
   loops, module-param gating.

Round 97 must not be built or deployed without explicit user authorization.

## 7. Source changes, builds, restoration

None. No build, no new candidate, no module load, no GPU run. Phone state
checked read-only: vendor module `6843bf0e...486d2c` (1261568 bytes)
loaded, `/proc/pvr/gpu00` present.

## 8. Git

- Mesa fork: unchanged (`3ce91f4c9d3`).
- DDK: unchanged (`34f06da3c`).
- `pvr-ddk-reverse`: this document plus `analysis/round96/smem_evidence.txt`.

## 9. Single next action

Await explicit authorization for Round 97: implement, audit, build and
deploy the bounded shared-memory-only capture (FWCC+0x1c, context state
ISP_STORE, HWR flags/HWRINFO/trace correlation), then one controlled
triangle run with vendor restore. Parallel static fallback if no build is
authorized: deeper analysis of `FUN_c0012d7c` return conditions.
