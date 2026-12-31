#!/usr/bin/env python3
"""Stacking FPS Unlock, for the Windows Stack.exe run through Proton or Wine.
Install: python3 stacking_fps.py [fps]     Uninstall: python3 stacking_fps.py restore
"""
import hashlib, os, shutil, struct, sys

os.chdir(os.path.dirname(os.path.abspath(__file__)))
EXE, BAK = "Stack.exe", "Stack.exe.bak"
# sha256: name, tick offset, rate offset, rate address, rate load offsets
BUILDS = {
    "c1153d02ed8c03020ec978e38d268f2466a30972ebca8fb788d844556abfbbd8":
        ("GOG", 0x598B28, 0x543AA0, 0x9452A0, (0x220CB8, 0x2223E1)),
    "fe6ecd41efda4a96de618f5b2b23c6bbd7009ffadc1a97de2122ee2fb1420f35":
        ("Steam", 0x59AF88, 0x544210, 0x945610, (0x221978, 0x2230A1)),
}

def digest(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()

if not os.path.exists(EXE):
    sys.exit("Stack.exe not found. Put this script next to it.")
if sys.argv[1:] == ["restore"]:
    if not os.path.exists(BAK):
        sys.exit("No backup found.")
    shutil.copy2(BAK, EXE)
    sys.exit("Original Stack.exe restored.")

if digest(EXE) in BUILDS:          # unmodified: take a fresh backup
    shutil.copy2(EXE, BAK)
build = BUILDS.get(digest(BAK)) if os.path.exists(BAK) else None
if not build:
    sys.exit("Unsupported Stack.exe version. Nothing changed.")

text = sys.argv[1] if len(sys.argv) > 1 else input("Target FPS (30-240, Enter for 60): ").strip() or "60"
if not text.isdigit() or not 30 <= int(text) <= 240:
    sys.exit("Invalid number.")
fps = int(text)

name, tick, rate, addr, loads = build
with open(BAK, "rb") as f:
    d = bytearray(f.read())
d[tick:tick + 4] = struct.pack("<f", 1 / fps)
d[rate:rate + 4] = struct.pack("<f", fps)
for o in loads:
    d[o:o + 4] = struct.pack("<I", addr)
with open(EXE, "wb") as f:
    f.write(d)
print(f"Patched the {name} version for {fps} FPS.")
