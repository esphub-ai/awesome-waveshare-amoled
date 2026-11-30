"""Convert pinned upstream LVGL image arrays to the native LZ4 descriptor format."""
import ctypes
from pathlib import Path
import re
import struct
import sys

source, destination = map(Path, sys.argv[1:])
library = ctypes.CDLL("liblz4.so.1")
data_pattern = re.compile(r"(\buint8_t\s+(\w+)\[\]\s*=\s*\{)([^}]+)(\})")
compressed_arrays = set()

def compress(match):
    prefix, name, pixels, suffix = match.groups()
    raw = bytes(int(value, 16) for value in re.findall(r"0x([\da-fA-F]{2})\b", pixels))
    if not raw or re.sub(r"0x[\da-fA-F]{2}\b|[\s,]", "", pixels):
        raise ValueError(f"Expected literal bytes in {name}")
    buffer = ctypes.create_string_buffer(library.LZ4_compressBound(len(raw)))
    size = library.LZ4_compress_HC(raw, buffer, len(raw), len(buffer), 12)
    if size <= 0:
        raise ValueError(f"LZ4 compression failed for {name}")
    encoded = struct.pack("<III", 2, size, len(raw)) + buffer.raw[:size]
    compressed_arrays.add(name)
    print(f"{name}: {len(raw)} -> {len(encoded)} bytes")
    lines = [", ".join(f"0x{byte:02x}" for byte in encoded[i:i + 16])
             for i in range(0, len(encoded), 16)]
    return f"{prefix}\n    " + ",\n    ".join(lines) + f"\n{suffix}"

text = data_pattern.sub(compress, source.read_text())
if not compressed_arrays:
    raise ValueError(f"No image arrays found in {source}")
text, count = re.subn(r"(\.flags\s*=\s*)([^,}]+)", r"\1(\2) | LV_IMAGE_FLAGS_COMPRESSED", text)
if count == 0:
    text, count = re.subn(r"((\.header)?\.magic\s*=\s*LV_IMAGE_HEADER_MAGIC\s*,)",
                          r"\1 \2.flags = LV_IMAGE_FLAGS_COMPRESSED,", text)
if count != len(compressed_arrays):
    raise ValueError(f"Image descriptors did not match image arrays in {source}")
# Generated descriptors may spell the raw byte count as a literal expression.
if len(compressed_arrays) == 1:
    name = next(iter(compressed_arrays))
    text = re.sub(r"(\.data_size\s*=\s*)[^,]+", rf"\g<1>sizeof({name})", text)
destination.write_text(text)
