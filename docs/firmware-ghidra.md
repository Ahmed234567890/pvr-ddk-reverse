# Firmware analysis with Ghidra headless (microMIPS)

The GPU firmware `rgx.fw` is microMIPS (`EF_MIPS_ARCH_ASE_MICROMIPS` in
`e_flags`). Rizin/radare2 do not decode it; capstone does with
`CS_MODE_MICRO`, and Ghidra does fully (analysis + decompiler).

## Import and analyze

```sh
mkdir -p /tmp/opencode/ghidra_proj
ghidra-analyzeHeadless /tmp/opencode/ghidra_proj rgx_fw \
  -import rgx.fw -processor MIPS:LE:32:micro -overwrite
```

## Decompile a range

`scripts/DumpDecomp.java` (Ghidra script) prints the C of every function whose
entry point is in `[lo, hi)`:

```sh
ghidra-analyzeHeadless /tmp/opencode/ghidra_proj rgx_fw \
  -process rgx.fw -noanalysis \
  -scriptPath scripts -postScript DumpDecomp.java c0014000 c0014800
```

Note: Ghidra parses script args with `Long.parseLong(arg, 16)` in our script -
pass bare hex without the `0x` prefix.

## Findings so far

- RGX register block for the CDM: `0xcf800000`.
- `FUN_c0014404` is the CDM context restore: it loads the saved CDM state
  from a FW structure (`param_2`) into the hardware registers:
  `CDM_CONTEXT_PDS0 <- +0xa8` (bank A) or `+0xd0` (bank B, selected by a
  toggle bit), `CDM_CONTEXT_PDS1 <- +0xb0`, `CDM_TERMINATE_PDS <- +0xb8`,
  `CDM_TERMINATE_PDS1 <- +0xc0`.

## VDM/TA context state (microMIPS decompilation)

`FUN_c0010e1c` programs the VDM_*_TASK registers. It confirms from the
firmware side that the TA context-state structure matches DDK 1.18
`RGXFWIF_TAREGISTERS_CSWITCH`:

- structure base at `iVar3 + 0x150`:
  - `+0x00` (64-bit) -> HW reg `0x428` (VDM context state base addr)
  - `+0x10` (64-bit) -> HW reg `0xcc0` (TA context state base addr)
  - `+0x18` bank 0, `+0x68` bank 1 (stride 0x50 = 80 bytes, 2 banks)
- per bank (matches the DDK header field for field):
  - `+0x00` store_task0 -> `0x438`
  - `+0x08` store_task1 -> `0x440`
  - `+0x10` store_task2 -> `0x448`
  - `+0x18` resume_task0 -> `0x450`
  - `+0x20` resume_task1 -> `0x458`
  - `+0x28` resume_task2 -> `0x460`
  - `+0x30/+0x38` store_task3/4, `+0x40/+0x48` resume_task3/4

VDM register addresses (from rgx_cr_defs_km.h, same 0xcf800000 block):
STORE_TASK0 0x438, STORE_TASK1 0x440, STORE_TASK2 0x448,
RESUME_TASK0 0x450, RESUME_TASK1 0x458, RESUME_TASK2 0x460.
