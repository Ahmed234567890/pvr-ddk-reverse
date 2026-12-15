#!/usr/bin/env python3
"""Find code that references given strings in a Thumb-2 shared library
by scanning ADRP/ADD pairs (no relocations needed).

Usage: xref_strings.py <so> <string>...
Prints candidate code addresses where the string address is materialized.
"""
import subprocess
import sys

from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB, CS_MODE_LITTLE_ENDIAN
from capstone.arm import ARM_OP_IMM, ARM_OP_REG, ARM_OP_MEM

PAGE = 0x1000


def sections(so):
    out = subprocess.check_output(["readelf", "-SW", so], text=True)
    secs = []
    for line in out.splitlines():
        f = line.split()
        if len(f) > 6 and f[0].startswith("[") and f[1].startswith("."):
            try:
                name, addr, off, size = f[1], int(f[3], 16), int(f[4], 16), int(f[5], 16)
            except ValueError:
                continue
            secs.append((name, addr, off, size))
    return secs


def main():
    so = sys.argv[1]
    needles = sys.argv[2:]
    data = open(so, "rb").read()
    secs = sections(so)
    text = next(s for s in secs if s[0] == ".text")
    _, taddr, toff, tsize = text
    code = data[toff:toff + tsize]

    targets = {}
    for n in needles:
        idx = data.find(n.encode())
        if idx < 0:
            print(f"# string not found: {n}")
            continue
        # map file offset to VA
        va = None
        for name, addr, off, size in secs:
            if off <= idx < off + size:
                va = addr + (idx - off)
                break
        if va is not None:
            targets[va] = n
            print(f"# {n!r} at va 0x{va:x}")

    md = Cs(CS_ARCH_ARM, CS_MODE_THUMB | CS_MODE_LITTLE_ENDIAN)
    md.detail = True
    md.skipdata = True
    pending = {}  # reg -> target va from adrp
    hits = []

    # literal-pool references: a 32-bit word in .text equal to the string VA,
    # loaded by ldr rX, [pc, #imm]
    pool = {}
    for i in range(0, len(code) - 3, 4):
        val = int.from_bytes(code[i:i + 4], "little")
        if val in targets:
            pool[taddr + i] = targets[val]

    for insn in md.disasm(code, taddr):
        if insn.id == 0:
            pending.clear()
            continue
        m = insn.mnemonic
        if m in ("ldr", "ldr.w") and insn.operands and len(insn.operands) == 2:
            o = insn.operands
            if o[0].type == ARM_OP_REG and o[1].type == ARM_OP_MEM and o[1].mem.base == 15:
                lit = ((insn.address + 4) & ~3) + o[1].mem.disp
                if lit in pool:
                    hits.append((insn.address, pool[lit]))
        if m.startswith("adr") and insn.operands and insn.operands[0].type == ARM_OP_IMM:
            dst = insn.operands[0].reg
            imm = insn.operands[1].imm if len(insn.operands) > 1 else 0
            base = insn.address & ~0xfff if m == "adrp" else (insn.address & ~0x3) + 4
            page = base + imm
            pending[dst] = page
        elif m.startswith("add") and len(insn.operands) >= 3:
            o = insn.operands
            if o[0].type == ARM_OP_REG and o[1].type == ARM_OP_REG and o[2].type == ARM_OP_IMM:
                page = pending.get(o[1].reg)
                if page is not None:
                    va = page + o[2].imm
                    if va in targets:
                        hits.append((insn.address, targets[va]))
                    pending.pop(o[1].reg, None)
        elif m in ("mov", "movw") and insn.operands and insn.operands[0].type == ARM_OP_REG:
            pending.pop(insn.operands[0].reg, None)

    for addr, name in hits:
        print(f"0x{addr:x} references {name!r}")


if __name__ == "__main__":
    main()
