#!/usr/bin/env python3
"""Minimal zipalign: rewrites a zip so stored entries start on 4-byte
boundaries (and .so files on 16 KB boundaries)."""
import sys, struct, zlib, zipfile

src, dst = sys.argv[1], sys.argv[2]
zin = zipfile.ZipFile(src)
out = bytearray()
central = []


def dos_time(dt):
    return (
        (dt[3] << 11) | (dt[4] << 5) | (dt[5] // 2),
        ((dt[0] - 1980) << 9) | (dt[1] << 5) | dt[2],
    )


for info in zin.infolist():
    name = info.filename.encode("utf-8")
    data = zin.read(info.filename)
    method = info.compress_type
    align = 16384 if info.filename.endswith(".so") else 4
    if info.is_dir():
        method = 0
        data = b""
    if method == 8:
        co = zlib.compressobj(9, zlib.DEFLATED, -15)
        payload = co.compress(data) + co.flush()
    else:
        method = 0
        payload = data
    crc = zlib.crc32(data) & 0xFFFFFFFF
    csize = len(payload)
    usize = len(data)

    extra = info.extra
    offset = len(out)
    if method == 0:
        base = offset + 30 + len(name) + len(extra)
        s = (align - base % align) % align
        while s < 4:
            s += align
        # padding extra field (id 0xD935) of total size s
        extra = extra + struct.pack("<HH", 0xD935, s - 4) + b"\x00" * (s - 4)

    t, d = dos_time(info.date_time)
    flags = info.flag_bits & ~0x08
    out += struct.pack(
        "<IHHHHHIIIHH", 0x04034B50, 20, flags, method, t, d,
        crc, csize, usize, len(name), len(extra)
    )
    out += name + extra
    assert len(out) - offset == 30 + len(name) + len(extra)
    if method == 0:
        assert len(out) % align == 0, (info.filename, len(out) % align)
    out += payload

    central.append((name, extra, method, t, d, crc, csize, usize,
                    info.external_attr, offset))

cd_start = len(out)
for (name, extra, method, t, d, crc, csize, usize, ext, offset) in central:
    out += struct.pack(
        "<IHHHHHHIIIHHHHHII", 0x02014B50, 20, 20, 0, method, t, d,
        crc, csize, usize, len(name), len(extra), 0, 0, 0,
        ext, offset
    )
    out += name + extra
cd_size = len(out) - cd_start
out += struct.pack("<IHHHHIIH", 0x06054B50, 0, 0,
                   len(central), len(central), cd_size, cd_start, 0)

with open(dst, "wb") as f:
    f.write(out)
print("aligned", dst, len(out), "bytes")
