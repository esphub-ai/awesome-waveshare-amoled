"""Drop redundant opaque alpha bytes from the three factory test frames."""

import re
import sys
from pathlib import Path


image_dir = Path(sys.argv[1])
for color in "RGB":
    path = image_dir / f"_RGB_{color}_alpha_466x466.c"
    source = path.read_text(encoding="utf-8")
    marker = "#if LV_COLOR_DEPTH == 16 && LV_COLOR_16_SWAP != 0\n"
    _, _, branch = source.partition(marker)
    pixels = bytes.fromhex(" ".join(re.findall(r"0x([a-fA-F0-9]{2})\b", branch.split("#endif")[0])))
    if len(pixels) != 466 * 466 * 3 or any(alpha != 255 for alpha in pixels[2::3]):
        raise ValueError(f"{path.name} must be a fully opaque 466 x 466 RGB565 frame")

    rgb565 = bytearray(466 * 466 * 2)
    rgb565[::2] = pixels[::3]
    rgb565[1::2] = pixels[1::3]
    initializer = "\n".join(
        "  " + ", ".join(f"0x{byte:02x}" for byte in rgb565[start : start + 24]) + ","
        for start in range(0, len(rgb565), 24)
    )
    array_start = source.index("[] = {") + len("[] = {")
    array_end = source.index("};", array_start)
    source = source[:array_start] + "\n" + initializer + "\n" + source[array_end:]
    source = source.replace("LV_IMG_CF_TRUE_COLOR_ALPHA", "LV_IMG_CF_TRUE_COLOR")
    source = source.replace("217156 * LV_IMG_PX_SIZE_ALPHA_BYTE", f"{len(rgb565)}")
    path.write_text(source, encoding="utf-8")
