# Round 70 - RGXCreateFreeList2 analysis

## 1. Vendor KM function [OBS]

`RGXCreateFreeList2` (0x7a35c-0x7aae8) is a real implementation with its
own prologue. Call inventory (addresses are decisive references):

| Address | Call |
|---|---|
| 0x7a3bc | OSGetPageShift |
| 0x7a3c8-0x7a40c | OSGetPageSize (6x) |
| 0x7a484 | AcquireValidateRefCriticalBuffer |
| 0x7a490 | OSAllocZMem |
| 0x7a60c | **DevmemSubAllocateAndMap** |
| 0x7a658 | OSFreeMem |
| 0x7a660 | UnrefAndReleaseCriticalBuffer |
| 0x7a6d0 | RGXSetFirmwareAddress |
| 0x7a734/0x7a768 | mutex_lock / mutex_unlock |
| 0x7a774 / 0x7a7c8 | DevmemAcquireCpuVirtAddr / DevmemReleaseCpuVirtAddr |
| 0x7a7d8 | RGXGrowFreeList |
| 0x7a830/0x7a84c | mutex_lock / mutex_unlock |
| 0x7a854 | RGXUnsetFirmwareAddress |
| 0x7a860 | DevmemReleaseDevVirtAddr |
| 0x7a868 | DevmemFree |
| 0x7a870 | PMRUnrefPMR |
| 0x7a890 | PVRSRVStatsUpdateFreelistStats |

## 2. v1 comparison [DDK]

Our preserved v1 `RGXCreateFreeList()` (rgxta3d.h:325) already takes

```
sFreeListDevVAddr, psFreeListPMR, uiFreeListPMROffset
```

i.e. the client supplies the free-list memory. The v2 client instead passes
a `free_list_reservation` handle, and the KM carves the memory out of that
reservation with `DevmemSubAllocateAndMap` (0x7a60c), later released with
`DevmemFree` + `PMRUnrefPMR` (0x7a868/0x7a870).

So the v2 delta is: **reservation-backed suballocation replaces the
client-provided PMR/offset**, and the rest of the free-list machinery
(RGXSetFirmwareAddress, RGXGrowFreeList, stats) is reused.

## 3. What blocks implementation

The exact `DevmemSubAllocateAndMap` arguments (size, alignment, flags,
output PMR/dev VA/offset), the reservation-handle type used by the client
for this command, and the precise rollback order have not been decoded from
the KM body. Implementing the wrapper from this partial map would require
guessing several parameters, which the project rules forbid for kernel code
that runs under the GPU driver.

## 4. Files changed

None.

## 5. Parity

MM 48/49 (only 44 missing), RGXTA3D 14/17. Unchanged.

## 6. Build

No rebuild. Latest candidate remains
`ea73b43f923aafd5f5ff67ae12d7e2b520001a37eb738d9d24c48a387eac161c`.

## 7. Next

Decode the 0x7a5xx-0x7a6d0 window (DevmemSubAllocateAndMap arguments and
the reservation object accesses) and the client struct's handle type, then
implement command 15.

## 8. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); no candidate was loaded or deployed.
