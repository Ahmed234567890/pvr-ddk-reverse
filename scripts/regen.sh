#!/bin/sh
# Regenerate the annotated ASM listings from a local pvrsrvkm.ko.
# Usage: ./regen.sh [path/to/pvrsrvkm.ko]
# Requires: llvm-objdump, readelf, python3.  The .ko is NOT part of this repo.
set -eu
KO="${1:-pvrsrvkm.ko}"
[ -f "$KO" ] || { echo "usage: $0 [pvrsrvkm.ko]"; exit 1; }
cd "$(dirname "$0")/.."
mkdir -p asm
SYMS="${SYMS:-PVRSRVBridgeRGXKickTA3D2 PVRSRVBridgeRGXSubmitTransfer2 PVRSRVBridgeRGXKickCDM2}"

readelf -r "$KO" | awk '$1 ~ /^[0-9a-f]+$/ && NF >= 5 {off=$1; type=$3; sym=$5; if (type ~ /CALL26/) print off, sym}' > relocs_calls.txt

for sym in $SYMS; do
    llvm-objdump -d --disassemble-symbols="$sym" "$KO" > "asm/$sym.S" 2>&1 || true
    python3 - "$sym" <<'PY'
import re, sys
sym = sys.argv[1]
rel = {}
for line in open('relocs_calls.txt'):
    off, s = line.split()
    rel[int(off, 16)] = s
out = []
for line in open(f'asm/{sym}.S'):
    m = re.match(r'\s+([0-9a-f]+):.*\bbl\b', line)
    if m:
        off = int(m.group(1), 16)
        if off in rel:
            line = line.rstrip('\n') + f'   ; CALL {rel[off]}\n'
    out.append(line)
open(f'asm/{sym}.annotated.S', 'w').writelines(out)
print(f'{sym}: annotated')
PY
done
