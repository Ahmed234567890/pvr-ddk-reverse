# Round 67 - DevmemXIntMapPages and UnmapPages audit

## 1. UnmapPages audit

The Round 66 implementation matches the vendor's established behavior:
array pointer from `+0x20`, stride 8, zero entries skipped,
`PMRUnrefPMR2` per populated entry (0x1a038), entry cleared afterwards
(0x1a040), reservation mutex held, `MMU_UnmapPages` for the range at
`base + (virt << log2)`. No discrepancy was found, so nothing was changed.

## 2. MapPages - complete behavior [OBS]

Call inventory of `DevmemXIntMapPages` (KM 0x1a178):
`PMRGetMaxChunkCount` 0x1a1b4, `PMR_IsSparse` 0x1a21c, `PMR_Flags`
0x1a228/0x1a298, `PMR_GetLog2Contiguity` 0x1a234/0x1a244, `mutex_lock`
0x1a420, `MMU_MapPages` 0x1a450, `PMRRefPMR2` 0x1a47c, `PMRUnrefPMR2`
0x1a48c, `mutex_unlock` 0x1a49c/0x1a738.

Validation (before the mutex):
- physical range: `phys + count` overflow-checked, bounded by the PMR's
  page capacity (0x1a1c8);
- virtual range: `virt + count` overflow-checked, bounded by
  `reservation size >> log2` (0x1a1f8);
- flag mask: bits outside `0x8EF` rejected (`tst x25, #-0x710`,
  0x1a200), then PMR sparsity/flag/contiguity consistency checks.

Mapping (under the mutex):
- `MMU_MapPages(mmu_ctx, flags, base + (virt_page_offset << log2),
  psPMR, phys_page_offset, page_count, NULL, log2)` - device address
  computed by `lsl`/`add` at 0x1a430/0x1a434, arguments set at
  0x1a440-0x1a44c.

Per-page bookkeeping (loop 0x1a478-0x1a474):
- `PMRRefPMR2(psPMR)` (0x1a47c) - the reference is always acquired first;
- if the array entry is non-zero, `PMRUnrefPMR2(old)` (0x1a48c);
- store the PMR token in the entry (0x1a468);
- advance by 8, decrement the page count.

The earlier apparent "store before reference" was a loop-tail layout artifact:
0x1a468 is the loop body's tail, reached only after 0x1a47c/0x1a48c.

## 3. Implementation (DDK commit 7f10f99)

`DevmemXIntMapPages()` added to `devicemem_server.c` and declared in
`devicemem_server.h`.

Substitutions for vendor-only APIs, documented in code:
- `PMRRefPMR2`/`PMRUnrefPMR2` -> `PMRRefPMR`/`PMRUnrefPMR`;
- `PMRGetMaxChunkCount` -> `PMR_LogicalSize() >> log2_page` as the PMR page
  bound.

## 4. Build

DDK build succeeded.

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`e338575a5aeb81a78a566cb014a47cfa97df5be460a686b83d4ff229b75c88da`

Symbols: `DevmemXIntReserveRange` 0x19ab8, `DevmemXIntMapPages` 0x19dbc,
`DevmemXIntUnmapPages` 0x19f60, `DevmemXIntUnreserveRange` 0x1a03c, plus
the type-42 backend.

## 5. Remaining

- Bridge commands 40-43 are not registered yet (MM parity 44/49,
  RGXTA3D 14/17).
- No runtime testing.

## 6. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); the candidate was not loaded or deployed.
