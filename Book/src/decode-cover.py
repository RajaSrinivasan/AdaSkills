#!/usr/bin/env python3
"""Decode images/cover-art.jpg.b64 into images/cover-art.jpg before render."""
from pathlib import Path
import base64

src = Path("images/cover-art.jpg.b64")
dst = Path("images/cover-art.jpg")
if not src.is_file():
    raise SystemExit(f"missing {src}")
data = base64.b64decode("".join(src.read_text().split()), validate=True)
dst.parent.mkdir(parents=True, exist_ok=True)
if not dst.is_file() or dst.read_bytes() != data:
    dst.write_bytes(data)
    print(f"wrote {dst} ({len(data)} bytes)")
else:
    print(f"{dst} is up to date ({len(data)} bytes)")
