#!/usr/bin/env python3
# Copy the Xvfb :1 desktop into the viewer app's frame file (BGRA rows,
# 16-byte header: magic, sequence, width, height), at about 10 fps.
import os
import struct
import subprocess
import time

os.environ['DISPLAY'] = ':1'
OUT = '/mnt/android-data/data/org.ge8322.desktop/files/frame.bin'
MAGIC = 0x47455331


def grab():
    xwd = subprocess.run(['xwd', '-root', '-silent'], capture_output=True,
                         timeout=10).stdout
    if len(xwd) < 100:
        return None
    fields = struct.unpack('>20I', xwd[:80])
    header_size = fields[0]
    width, height = fields[4], fields[5]
    bits_per_pixel, bytes_per_line = fields[11], fields[12]
    ncolors = fields[19]
    data = xwd[header_size + ncolors * 12:]
    if bits_per_pixel != 32 or len(data) < bytes_per_line * height:
        return None
    return width, height, bytes_per_line, data


def main():
    seq = 0
    while True:
        r = grab()
        if r:
            width, height, pitch, data = r
            tmp = OUT + '.tmp'
            try:
                with open(tmp, 'wb') as f:
                    f.write(struct.pack('<4I', MAGIC, seq, width, height))
                    f.write(data[:pitch * height])
                os.replace(tmp, OUT)
                seq = (seq + 1) & 0xffffffff
            except OSError as ex:
                time.sleep(1)
        time.sleep(0.1)


main()
