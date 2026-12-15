#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"

build() {
    local dir="$root/packages/$1"
    [ -f "$dir/pkg.conf" ] || { echo "missing pkg.conf: $1" >&2; exit 1; }
    [ -f "$dir/build.sh" ] || { echo "missing build.sh: $1" >&2; exit 1; }

    local name="" version="" arch="" url="" sha256="" depends=""
    # shellcheck disable=SC1090
    source "$dir/pkg.conf"

    local out="$root/dist/${name}-${version}-${arch}.tar.zst"
    if [ -f "$out" ] && [ "${FORCE:-0}" != "1" ]; then
        echo "==> skip $name ($version) - already built"
        return 0
    fi
    echo "==> building $name ($version)"

    local work="$root/work/$name"
    local src="$work/src"
    local pkg="$work/pkg"
    rm -rf "$work"
    mkdir -p "$src" "$pkg"

    if [ -n "${url:-}" ]; then
        local fname="${url##*/}"
        curl -fsSL "$url" -o "$src/$fname"
        if [ -n "${sha256:-}" ]; then
            echo "$sha256  $src/$fname" | sha256sum -c -
        fi
        case "$fname" in
            *.tar.gz|*.tgz|*.tar.xz|*.tar.bz2|*.tar.zst)
                tar -xf "$src/$fname" -C "$src"
                ;;
            *.zip)
                unzip -q "$src/$fname" -d "$src"
                ;;
        esac
    fi

    export SRC="$src" PKG="$pkg" JOBS="$(nproc)"
    (cd "$dir" && bash "$dir/build.sh")

    tar --zstd -cf "$out" -C "$pkg" .
    rm -rf "$work"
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
