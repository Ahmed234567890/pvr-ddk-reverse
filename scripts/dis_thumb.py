#!/usr/bin/env python3
"""Disassemble a Thumb function from an ELF .so using capstone.

Usage: dis_thumb.py <so> <symbol_or_addr> [size]
Addresses may be given as 0x1234 (Thumb bit handled automatically).
Prints instructions with resolved branch targets and PC-relative literals.
"""
import sys
import struct
import subprocess

from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB, CS_MODE_LITTLE_ENDIAN
from capstone.arm import ARM_OP_IMM, ARM_OP_MEM


def read_text(so):
    out = subprocess.check_output(["readelf", "-SW", so], text=True)
    for line in out.splitlines():
        f = line.split()
        # [Nr] Name Type Address Off Size ...
        if len(f) > 6 and f[1] == ".text":
            addr = int(f[3], 16)
            off = int(f[4], 16)
            size = int(f[5], 16)
            data = open(so, "rb").read()[off:off + size]
            return addr, data
    raise SystemExit("no .text")


def symbols(so):
    syms = []
    for args in (["-sW", so], ["-sW", so, "--dyn-syms"]):
        try:
            out = subprocess.check_output(["readelf"] + args, text=True,
                                          stderr=subprocess.DEVNULL)
        except subprocess.CalledProcessError:
            continue
        for line in out.splitlines():
            parts = line.split()
            if len(parts) >= 8 and parts[3] == "FUNC":
                try:
                    val = int(parts[1], 16)
                except ValueError:
                    continue
                syms.append((val & ~1, parts[7]))
    return sorted(set(syms))


def resolve(syms, target):
    best = None
    for val, name in syms:
        if val <= target:
            best = (val, name)
        else:
            break
    if best is None:
        return ""
    val, name = best
    return f"  ; {name}+0x{target - val:x}" if target != val else f"  ; {name}"


def main():
    so = sys.argv[1]
    where = sys.argv[2]
    size = int(sys.argv[3], 0) if len(sys.argv) > 3 else None
    if where.startswith("0x") or where.isdigit():
        start = int(where, 0)
    else:
        out = subprocess.check_output(["readelf", "-sW", so], text=True,
                                      stderr=subprocess.DEVNULL)
        start = None
        for line in out.splitlines():
            parts = line.split()
            if len(parts) >= 8 and parts[7] == where:
                start = int(parts[1], 16)
                if size is None and parts[2].isdigit():
                    size = int(parts[2])
                break
        if start is None:
            raise SystemExit(f"symbol {where} not found")
    thumb = start & 1
    start &= ~1
    text_addr, text = read_text(so)
    if start < text_addr:
        start += text_addr  # symbol relative to text? keep simple
    code = text[start - text_addr: start - text_addr + (size or 4096)]
    syms = symbols(so)

    md = Cs(CS_ARCH_ARM, CS_MODE_THUMB | CS_MODE_LITTLE_ENDIAN)
    md.detail = True
    print(f"# thumb={bool(thumb)} start=0x{start:x} size={len(code)}")
    for insn in md.disasm(code, start):
        line = f"    {insn.address:x}: {insn.bytes.hex():16} {insn.mnemonic:8} {insn.op_str}"
        extra = ""
        for op in insn.operands:
            if op.type == ARM_OP_IMM:
                extra = resolve(syms, op.imm)
            elif op.type == ARM_OP_MEM and op.mem.base == 15:  # pc-relative
                lit = insn.address + 4 + op.mem.disp
                lit &= ~3
                val = struct.unpack("<I", code[lit - start: lit - start + 4])[0]
                extra = f"  ; [0x{lit:x}] = 0x{val:x}"
        print(line + extra)


if __name__ == "__main__":
    main()
