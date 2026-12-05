#!/usr/bin/env python3
"""Import only original archive bytes matching the supplied archive hashes."""
import hashlib
import io
import pathlib
import subprocess
import sys
import tempfile
import zipfile

KITS = {
    "ROSEGARDEN": [
        ("rosegarden-21.zip", "a5ca5e33f7f8d9438f21e8636a0fa2c018a3510ac5b19ecdfdb3f7d8e9a67d32", 441, "rosegarden-2_1_orig", [
            "https://www.digiater.nl/openvms/decus/decwindows/rosegarden-21.zip",
            "https://www.digiater.nl/openvms/decus/vmslt06a/tk/rosegarden-21.zip",
            "https://www.digiater.nl/openvms/freeware/v40/rosegarden/rosegarden-21.zip",
        ]),
    ],
    "TIMIDITY": [
        ("timidity-02i.zip", "2d6c3261d6376257e984d48ed93c91b483bb6236fc94306a7fc6775c7221f9d0", 121, "timidity-0_2i", [
            "https://www.digiater.nl/openvms/freeware/v40/timidity/timidity-02i.zip",
            "https://www.digiater.nl/openvms/decus/decwindows/timidity-02i.zip",
        ]),
        ("TIMIDITYXX-2_10_050.zip", "d1e9ce3087ec7f02baf21c297d51e1c925265db37f5d790e50894ace3bc3c3b2", 422, "timidityxx-2_10_0", [
            "https://www.digiater.nl/openvms/freeware/v50/timidityxx-2_10_0/timidityxx-2_10_0.zip",
            "https://www.digiater.nl/openvms/freeware/v50/timidityxx-2_10_0/timidityxx-2100.zip",
            "https://www.digiater.nl/openvms/decus/decwindows/timidityxx-2100.zip",
            "https://www.digiater.nl/openvms/decus/vmslt06a/tk/timidityxx-2100.zip",
        ]),
    ],
}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def fetch(filename, expected, urls, target):
    if target.is_file():
        data = target.read_bytes()
        if digest(data) == expected:
            return data
    with tempfile.TemporaryDirectory() as tmp:
        p = pathlib.Path(tmp) / "candidate.zip"
        for url in urls:
            print("Trying", url, flush=True)
            result = subprocess.run(["curl", "--fail", "--location", "--max-time", "45", "-o", str(p), url])
            if result.returncode:
                continue
            data = p.read_bytes()
            if digest(data) == expected:
                return data
            # A mirror may wrap the exact historical ZIP in a larger ZIP.
            try:
                with zipfile.ZipFile(io.BytesIO(data)) as z:
                    for member in z.infolist():
                        if member.filename.lower().endswith(".zip"):
                            nested = z.read(member)
                            if digest(nested) == expected:
                                return nested
            except zipfile.BadZipFile:
                pass
            print("Checksum mismatch; refusing substitute", digest(data), flush=True)
    raise RuntimeError("Exact archive unavailable: " + filename)

failed = []
for folder, kits in KITS.items():
    root = pathlib.Path(folder)
    root.mkdir(exist_ok=True)
    for filename, expected, count, prefix, urls in kits:
        try:
            data = fetch(filename, expected, urls, root / filename)
            with zipfile.ZipFile(io.BytesIO(data)) as z:
                assert z.testzip() is None
                members = [m for m in z.infolist() if not m.is_dir()]
                assert len(members) == count
                lines = []
                for m in members:
                    p = pathlib.PurePosixPath(m.filename)
                    assert not p.is_absolute() and ".." not in p.parts and p.parts[0] == prefix
                    b = z.read(m)
                    target = root.joinpath(*p.parts)
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(b)
                    lines.append(f"{digest(b)}  {p.as_posix()}")
                (root / filename).write_bytes(data)
                (root / (filename + ".SHA256SUMS")).write_text("\n".join(lines) + "\n")
            print("Verified and extracted", filename, count, "files", flush=True)
        except Exception as e:
            failed.append(filename)
            print(e, flush=True)
if failed:
    print("Missing exact archives:", ", ".join(failed), flush=True)
    sys.exit(1)
