#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"

build() {
    local dir="$root/packages/$1"
    [ -f "$dir/PKGBUILD" ] || { echo "missing PKGBUILD: $1" >&2; exit 1; }
    (cd "$dir" && PKGDEST="$root/dist" PKGEXT=".pkg.tar.zst" makepkg -fc --noconfirm)
}

[ $# -gt 0 ] || { echo "usage: $0 <pkg>... | --all" >&2; exit 1; }

if [ "$1" = "--all" ]; then
    for d in "$root/packages"/*/; do
        [ -d "$d" ] && build "$(basename "$d")"
    done
else
    for pkg in "$@"; do
        build "$pkg"
    done
fi
