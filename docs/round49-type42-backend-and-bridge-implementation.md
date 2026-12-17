# Round 49 - type-42 backend and MM bridge handlers

## 1. Remaining destruction details

### A1. Handle-release framework behavior - RESOLVED [DDK]

From the preserved DDK source
(`driver/services/server/common/handle.c`,
`driver/services/server/include/handle.h:162`):

- `typedef PVRSRV_ERROR (*PFN_HANDLE_RELEASE)(void *pvData);` - the release
  callback **returns an error**, it is not void.
- `HandleFreePrivData()` invokes it and aborts on failure:

```c
eError = psHandleData->pfnReleaseData(psHandleData->pvData);
if (eError != PVRSRV_OK) {
    if (PVRSRVIsRetryError(eError)) { ...retry message... }
    else { PVR_LOG_ERROR(eError, "pfnReleaseData"); }
    return eError;
}
psHandleData->pfnReleaseData = NULL;   /* only on success */
```

Consequences:

- The callback runs during handle destruction, before the handle data is
  freed.
- On a callback error the handle is **not** destroyed and the callback is
  kept, so a later release can retry.
- The type-42 reservation therefore remains reachable through its handle
  when `DevmemIntUnmapPMR2` fails, which is consistent with
  `UnreserveRangeAndUnmapPMR2` skipping the unreserve.
- Retry errors are explicitly tolerated by the framework.

### A2. Heap destruction tail - NOT COMPLETED

The atomic decrement of the heap reference count at `[heap+0x30]` and the
zero-transition cleanup at ~0x1b214 have not been decoded.

### A3. Mutex destruction - NOT COMPLETED

The vendor cleanup frees the mutex object with `OSFreeMem`; whether this
Linux build performs an explicit destroy is not yet established.

## 2. Implementation status

The backend (Part B) and handlers 45-48 (Part C) were **not implemented**
this round: A2/A3 and several ownership details remain open, and this
session reached its execution limit. No source change was made.

Registration parity unchanged: MM 40/49, RGXTA3D 14/17. No build, no
candidate module, no deployment.

## 3. Safety

The original vendor module is untouched and still running (sha256
`6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`).

## 4. Next experiment

Decode A2 (heap reference-count zero path) and A3 (mutex destroy presence)
in the vendor disassembly, then implement the backend and handlers 45-48.
