# Round 80 - ISP observability boundary and native Mesa 3D submission trace

Analysis only; no vendor binaries included. No hardware experiment was
performed.

## 1. Submission path (native Mesa PVR Vulkan)

`vkQueueSubmit`
-> `PVR_PER_ARCH(srv_winsys_render_submit)` (`pvr_arch_srv_job_render.c`)
-> `srv_geometry_cmd_init` / `srv_fragment_cmd_init` (TA/3D command build)
-> `pvr_srv_rgx_kick_render2` (`pvr_srv_bridge.c`, 256-byte packed KICKTA3D2)
-> ioctl `PVR_SRV_BRIDGE_RGXTA3D` / `RGXKICKTA3D2`
-> `PVRSRVBridgeRGXKickTA3D2`
-> `RGXKickTA3DKM`
-> `RGXScheduleCommand` for GEOM and FRAG
-> `RGXScheduleCommandAndGetKCCBSlot`
-> `PVRSRVPowerLock` + `PVRSRVSetDevicePowerStateKM(ON)`
-> `RGXPreKickCacheCommand`
-> `RGXSendCommandAndGetKCCBSlot` (KCCB write + FW kick)
-> `PVRSRVPowerUnlock`
-> firmware KCCB processing.

The earlier `EINVAL` was the bridge ABI mismatch (kernel accepts exactly
256 bytes in / 12 bytes out). The current failure is after the TA has run.

## 2. Failure timeline

| Stage | Evidence | State |
|---|---|---|
| 1 Command construction | TA/3D commands built, valid MList from real geometry | proven working |
| 2 TA execution | TA completion verified after `regs->tpu = 0x9300` | proven working |
| 3 TA completion | firmware completed the TA | proven working |
| 4 MList production | real geometry produces valid MList | proven working |
| 5 3D scheduling | KICKTA3D2 returns success, FW sees the 3D kick | proven working |
| 6 FW notification | HWRTData busy in older dumps | proven working |
| 7 ISP state transition | `RGX_CR_PERF_3D_PHASE` count 0 | known failure |
| 8 USC/PDS launch | USC slots 0 | not yet reached |
| 9 Completion fence | timeline semaphore never signals | known failure (downstream) |

## 3. Power/lock boundary for sampling

`RGXScheduleCommandAndGetKCCBSlot` (`rgxfwutils.c`) acquires
`PVRSRVPowerLock`, calls `PVRSRVSetDevicePowerStateKM(..., ON)`, then runs
`RGXPreKickCacheCommand` (which already reads/writes GPU registers) and
`RGXSendCommandAndGetKCCBSlot`, and releases the power lock afterwards.
Therefore:

- earliest safe point: after the power-ON transition succeeds;
- latest safe point: before `PVRSRVPowerUnlock`;
- outside this window register access is not guaranteed.

## 4. ISP state with confirmed definitions

| Register | Address | Meaning |
|---|---|---|
| `RGX_CR_CLK_STATUS` | core | ISP clock gated/running bit - gate for any ISP read |
| `RGX_CR_ISP_STATUS` | 0x1038 | ACTIVE, EOR, SPLIT_MAX bits |
| `RGX_CR_PERF_3D_PHASE` | 0x6010 | 32-bit 3D phase count (the HWR "phase count") |

## 5. Proposed sampling sequence

- S0: after power-ON, before `RGXPreKickCacheCommand`;
- S1: after pre-kick, before KCCB slot acquisition;
- S2: after `RGXSendCommandAndGetKCCBSlot` (slot, write offset, FW kick);
- read `RGX_CR_CLK_STATUS` first and only read `ISP_STATUS` /
  `PERF_3D_PHASE` when the ISP clock is running; otherwise record
  "not readable";
- never read after the power unlock.

Each entry would record: sequence, DM, command type, KCCB slot, KCCB
write/read offsets, timestamps, clock status, ISP fields, validity flags.

## 6. Why no sampler was implemented

- A non-blocking readout outside the scheduling path does not exist yet;
  it would require a new debug entry (`debug_common.c`), storage and a
  show callback, plus the sampler itself.
- Synchronous MMR reads on an already-wedged DM remain a bus-hang risk:
  earlier raw-MMR reads through kprobes hung the driver and triggered
  watchdog resets. A clock-gated read lowers but does not eliminate that
  risk, and the sampler runs while holding the power lock.
- The safe negative result was preferred over another GPU hang.

## 7. Next observability requirement

A preallocated, bounded sampler with a DI/proc readout, armed only via a
debug configuration, reading ISP state solely inside the powered window
and only when `RGX_CR_CLK_STATUS` reports the ISP clock running.
