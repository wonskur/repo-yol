#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/gh_2.108.0_linux_amd64"
install -Dm755 "$dir/bin/gh" "$PKG/usr/bin/gh"
mkdir -p "$PKG/usr/share/man"
cp -a "$dir/share/man/"* "$PKG/usr/share/man/"
