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
