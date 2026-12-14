#!/usr/bin/env python3
import argparse
import hashlib
from pathlib import Path

BASE_URL = "https://github.com/wonskur/repo-yol/releases/download/packages"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def parse_conf(path: Path) -> dict[str, str]:
    data = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        data[k.strip()] = v.strip().strip("'\"")
    return data


def main():
    root = Path(__file__).resolve().parent.parent
    p = argparse.ArgumentParser()
    p.add_argument("--dist", type=Path, default=root / "dist")
    p.add_argument("--packages", type=Path, default=root / "packages")
    p.add_argument("--out", type=Path, default=root / "index.db")
    p.add_argument("--base-url", default=BASE_URL)
    p.add_argument("--skip-missing", action="store_true")
    args = p.parse_args()

    base = args.base_url.rstrip("/")
    rows = []

    for conf_path in sorted(args.packages.glob("*/pkg.conf")):
        cfg = parse_conf(conf_path)
        name = cfg["name"]
        ver = cfg["version"]
        arch = cfg["arch"]
        deps = cfg.get("depends", "")
        arc = args.dist / f"{name}-{ver}-{arch}.tar.zst"
        if not arc.is_file():
            if args.skip_missing:
                continue
            raise SystemExit(f"missing archive: {arc}")
        rows.append((
            name,
            f"{name}|{ver}|{arch}|{base}/{arc.name}|{sha256(arc)}|{arc.stat().st_size}|{deps}",
        ))

    if not rows:
        raise SystemExit("no packages found")

    rows.sort(key=lambda r: r[0])
    args.out.write_text("\n".join(line for _, line in rows) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
