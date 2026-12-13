#!/usr/bin/env python3
import argparse
import hashlib
import subprocess
from pathlib import Path

BASE_URL = "https://github.com/wonskur/repo-yol/releases/download/packages"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def pkginfo(archive: Path) -> tuple[str, str, str, list[str]]:
    out = subprocess.check_output(
        ["tar", "--use-compress-program=zstd", "-xOf", str(archive), ".PKGINFO"],
        text=True,
    )
    name = ver = arch = ""
    deps = []
    for line in out.splitlines():
        if "=" not in line or line.startswith("#"):
            continue
        k, v = (p.strip() for p in line.split("=", 1))
        if k == "pkgname":
            name = v
        elif k == "pkgver":
            ver = v
        elif k == "arch":
            arch = v
        elif k == "depend":
            deps.append(v)
    return name, ver, arch, deps


def main():
    root = Path(__file__).resolve().parent.parent
    p = argparse.ArgumentParser()
    p.add_argument("--dist", type=Path, default=root / "dist")
    p.add_argument("--out", type=Path, default=root / "index.db")
    p.add_argument("--base-url", default=BASE_URL)
    args = p.parse_args()

    archives = sorted(args.dist.glob("*.pkg.tar.zst"))
    if not archives:
        raise SystemExit(f"no .pkg.tar.zst in {args.dist}")

    base = args.base_url.rstrip("/")
    rows = []
    for arc in archives:
        name, ver, arch, deps = pkginfo(arc)
        rows.append((
            name,
            f"{name}|{ver}|{arch}|{base}/{arc.name}|{sha256(arc)}|{arc.stat().st_size}|{','.join(deps)}",
        ))

    rows.sort(key=lambda r: r[0])
    args.out.write_text("\n".join(line for _, line in rows) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
