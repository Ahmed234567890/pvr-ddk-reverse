#!/usr/bin/env python3
"""Disassemble the PowerVR Rogue firmware (microMIPS) to a text listing.

The rgx.fw ELF declares EF_MIPS_ARCH_ASE_MICROMIPS in e_flags; the entry
vector and code sections are microMIPS (mixed 16/32-bit). Capstone's MIPS
backend decodes them with CS_MODE_MICRO.

Usage: dis_rgx_fw.py <rgx.fw> > rgx_fw.micro.dis.S
"""
import re
import subprocess
import sys

from capstone import Cs, CS_ARCH_MIPS, CS_MODE_MIPS32, CS_MODE_LITTLE_ENDIAN, CS_MODE_MICRO

CODE_SECTIONS = ('.bootandnmitext', '.exctext', '.text', '.text.startup')


def sections(path):
    out = subprocess.check_output(['readelf', '-SW', path], text=True)
    for line in out.splitlines():
        m = re.match(r'\s*\[\s*\d+\]\s+(\S+)\s+(\S+)\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)', line)
        if m:
            yield m.group(1), int(m.group(3), 16), int(m.group(4), 16), int(m.group(5), 16)


def main():
    path = sys.argv[1]
    data = open(path, 'rb').read()
    md = Cs(CS_ARCH_MIPS, CS_MODE_MIPS32 + CS_MODE_LITTLE_ENDIAN + CS_MODE_MICRO)
    md.skipdata = True
    out = sys.stdout
    total = 0
    for name, addr, off, size in sections(path):
        if name not in CODE_SECTIONS:
            continue
        out.write(f'\n# --- {name} @ {addr:#x} ---\n')
        for insn in md.disasm(data[off:off + size], addr):
            if insn.id:
                out.write(f'{insn.address:08x}: {insn.mnemonic:10} {insn.op_str}\n')
                total += 1
            else:
                o = insn.address - addr
                out.write(f'{insn.address:08x}: .word {data[off + o:off + o + 4].hex()}\n')
    print(f'# total instructions: {total}', file=sys.stderr)


if __name__ == '__main__':
    main()
