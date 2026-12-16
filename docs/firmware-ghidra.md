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

## FWCOMMONCONTEXT layout confirmed from the firmware (round 3)

- `RGXFWIF_FWCOMMONCONTEXT` is **168 bytes (0xA8)** in this FW build. Proof:
  `RGXFWIF_FWRENDERCONTEXT` = sTAContext + s3DContext + sStaticRenderContextState,
  and `FUN_c0010e1c` addresses the static render context state at `ctx+0x150`
  (= 2 x 0xA8) and the TA bank tasks at `ctx+0x168` etc.
- FWCC field offsets proven by FW code:
  - `+0x00` psCCBCtl, `+0x04` psCCB (FW reads `*(ctx+4)` as the CCB base)
  - `+0x18` psContextState (FW reads it; bank selected by u16 at `+0x20`,
    which is `ui16TACurrentIdx` in `RGXFWIF_TACTX_STATE`)
  - `+0x88` **psFWMemContext** - CORRECTION: earlier notes described `+0x88`
    as a PDS data pointer; the DDK 1.18 struct field order shows it is the
    memory-context pointer.
- `RGXFWIF_TAREGISTERS_CSWITCH` (inside sStaticRenderContextState), bank 0 at
  `ctx+0x150`, bank stride 0x50, matches DDK 1.18 field for field:
  - `+0x00` VDM context state base -> HW `0xcf800428`
  - `+0x08` VDM context state resume addr
  - `+0x10` TA context state base -> HW `0xcf800cc0`
  - `+0x18/0x20/0x28` store task0-2 -> HW `0xcf800438/0x440/0x448`
  - `+0x30/0x38/0x40` resume task0-2 -> HW `0xcf800450/0x458/0x460`
- TA kick (`FUN_c0010e1c`): programs context bases + bank tasks, ORs a
  CCB-derived word into VDM_CONTEXT_RESUME_TASK0, then writes go bit
  `0xcf800468 = 1` and marks the command done (`cmd+0x44 = 1`). No early return
  exists in this function - the go bit is written unconditionally once the
  outer enable/done checks pass.
- TA register apply path located at `c001124e..c0011296`: reads `s6+0x20`,
  `+0x24`, `+0x28`, `+0x2c`, `+0x30` and writes hidden HW registers
  `0xcf800c18, 0xc20, 0xc00, 0xc08, 0xc10` (plus PDS info to `0xcf800c38..0xc44`
  from `s5+0x90/0xa0/0xa4`, and `0xcf800c80/0xc84/0xc88/0xc98`). The `s6` base
  is still to be identified (candidate: CMDTA register block).

## TA kick command handler FUN_c0011090 (round 4)

Reached from the CCB command dispatcher `FUN_c0006118` (jump table at
`0xc003344c`, `jrc`). Ghidra cannot disassemble it (unsupported compact
microMIPS encodings - `beqzc`, `swm32`, `movep`), so it is analysed from the
capstone listing: `asm/fw/ta_kick_handler.dis.S` (c0011090-c0011456).
A `ForceDecomp.java` Ghidra script (persist/ghidra/ghidra_scripts) can force
function creation, but the decompiler aborts on the bad pcode at c0011090.

Observed (capstone, manual reading):

- Entry: `beqzc $a1, end` - null context check.
- Reads `u16(a1+0x18)`, `word(a1+0x88)` (masked `& 0xc1fffffc`, null-checked,
  then used), `word(a1+0x1c)`; reads `u16(a2+0x10)`, `u16(a2+0x14)`,
  `word(a2+0x48)`; stores into `a0+0xc`/`a0+0x10`.
- Calls the PDS task launcher `FUN_c00050b0` (param = masked `a1+0x88`),
  then `FUN_c00012d7c`, then `FUN_c0008860` (register poll helper).
- Applies a register block from `s6 = *(s5+0x44) & 0xc1fffffc`
  (s5 = `u16(a2+0x14) & 0xc1fffffc`):
  `s6+0x20 -> 0xcf800c18`, `s6+0x24 -> 0xcf800c20`,
  `s6+0x28 -> 0xcf800c00`, `s6+0x2c -> 0xcf800c08`,
  `s6+0x30 -> 0xcf800c10`, and `s5+0x90/0xa0/0xa4 -> 0xcf800c40..c44`,
  `s6+4/8 -> 0xcf800c98/0xc80-0xc84`.
- Other hidden registers touched: 0xcf800248/24c, 0x258, 0xcb0/4/8, 0xce0,
  0xd20, 0xc68, 0xcf0, 0x1780, 0x17a0/4, 0x408-0x41c, 0x4098.
- Writes the context's done flag `fp+0x44` at the end of the register block.

At hang time (dd_live.log, saved on both phone SD and laptop persist/logs):
- VDM_CONTEXT_STORE_STATUS = 1 (COMPLETE, NEED_RESUME=0),
  all STORE/RESUME tasks = 0 - the TA was not mid context-switch.
- FW MIPS PC = 0xc0015f5c, the idle `wait` loop (`b16 -0xa`) - FW healthy.
