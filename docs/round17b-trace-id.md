# Round 17B - encoded CLEANUP trace identifier

## DDK definitions (rgx_fwif_sf.h, DDK 1.18@6267915)

```c
#define RGXFW_LOG_IDMARKER  (0x70000000U)   /* line 923 */
#define RGXFW_LOG_CREATESFID(a,b,e) \
   ((IMG_UINT32)(a) | ((IMG_UINT32)(b)<<12U) | ((IMG_UINT32)(e)<<16U)) | RGXFW_LOG_IDMARKER
#define RGXFW_LOG_IDMASK    (0xFFF00000U)
```

- CLEANUP group value: 2 (RGXFW_LOG_SFGROUPLIST order: NULL=0, MAIN=1, CLEANUP=2, ...)
- Trace ID (a) = 10 = RGXFW_SF_CLEANUP_HWRTD_BUSY_DEPRECATED2
- Argument count (e) = 4 (HWRTData addr, DM id, submitted, executed)

## Computed identifier

```
0x70000000 | (4 << 16) | (2 << 12) | 10
= 0x70000000 | 0x00040000 | 0x00002000 | 0x0000000A
= 0x7004200A
```

Binary: `0111 0000 0000 0100 0010 0000 0000 1010`

## Next search key in the firmware listing

Look for `0x7004200a` or its construction:
- `lui  $r, 0x7004` followed by `ori $r, $r, 0x200a`
- or `lui 0x7000` + `ori 0x200a` + `ori 0x2000` style folding
- or a pool constant.

microMIPS uses 16-bit immediates, so expect two or three folded instructions.

## Unresolved

- Matching firmware instructions not yet located (search not yet run on the
  full listing).
- Trace-helper calling convention and emitter address unknown.
