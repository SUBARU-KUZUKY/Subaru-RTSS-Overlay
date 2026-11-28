"""Validate the release manifest and published ZIP without extracting it."""
import hashlib
import io
import json
import re
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO = "SUBARU-KUZUKY/Subaru-RTSS-Overlay"
BASE = f"https://github.com/{REPO}/releases"
MAX_BYTES = 25 * 1024 * 1024

def require(ok, message):
    if not ok:
        raise ValueError(message)

def fetch(url, limit):
    req = urllib.request.Request(url, headers={"User-Agent": "Subaru-RTSS-Overlay-validation"})
    with urllib.request.urlopen(req, timeout=30) as response:
        data = response.read(limit + 1)
    require(len(data) <= limit, "Download exceeds safety limit")
    return data

def main():
    manifest = json.loads((ROOT / "version.json").read_text(encoding="utf-8"))
    version = manifest["version"]
    require(manifest["schema_version"] == 1, "Unsupported manifest schema")
    require(manifest["channel"] == "stable", "Expected stable manifest")
    require(re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version), "Invalid version")
    tag = "v" + version
    asset = manifest["asset"]
    name = f"Subaru-RTSS-Overlay-{tag}.zip"
    require(asset["name"] == name, "Unexpected asset name")
    require(manifest["release_url"] == f"{BASE}/tag/{tag}", "Invalid release URL")
    require(asset["url"] == f"{BASE}/download/{tag}/{name}", "Invalid asset URL")
    require(re.fullmatch(r"[a-f0-9]{64}", asset["sha256"]), "Invalid SHA-256")
    require(type(asset["size_bytes"]) is int and 0 < asset["size_bytes"] <= MAX_BYTES, "Invalid ZIP size")
    checksum_name = f"SHA256SUMS-{tag}.txt"
    require(manifest["checksums_url"] == f"{BASE}/download/{tag}/{checksum_name}", "Invalid checksum URL")
    for path in ("README.md", "CREDITS.md", "CHANGELOG.md", "docs/INSTALLATION.md",
                 "screenshots/generation-zero-v5.1.jpg", "CONTRIBUTING.md"):
        require((ROOT / path).is_file(), f"Missing {path}")
    for path in ("README.md", "CREDITS.md"):
        text = (ROOT / path).read_text(encoding="utf-8")
        require("https://github.com/SpheralComa441/RTSS-Overlay" in text, f"Missing upstream credit in {path}")
    checksum = fetch(manifest["checksums_url"], 16384).decode("utf-8-sig").split()
    require(checksum == [asset["sha256"], name], "Checksum file does not match manifest")
    data = fetch(asset["url"], MAX_BYTES)
    require(len(data) == asset["size_bytes"], "ZIP size mismatch")
    require(hashlib.sha256(data).hexdigest() == asset["sha256"], "ZIP hash mismatch")
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        require(sum(i.file_size for i in archive.infolist()) <= 50 * 1024 * 1024, "Uncompressed archive too large")
        require(archive.testzip() is None, "ZIP CRC check failed")
        names = archive.namelist()
        require(len(names) == len(set(names)), "Duplicate ZIP entries")
        for path in names:
            require(not path.startswith(("/", "\\")) and ".." not in path.replace("\\", "/").split("/") and ":" not in path, "Unsafe ZIP path")
        require(any(p.startswith("Profil/") and p.endswith(".ovl") for p in names), "Missing primary overlay")
        require(any(p.startswith("Secours/") and p.endswith(".ovl") for p in names), "Missing recovery overlay")
        require("CREDITS.txt" in names, "Missing archive credits")
        require("https://github.com/SpheralComa441/RTSS-Overlay" in archive.read("CREDITS.txt").decode("utf-8-sig"), "Missing original author link")
    print(f"{tag}: manifest, credits, published asset SHA-256 and ZIP CRC OK")

if __name__ == "__main__":
    main()
