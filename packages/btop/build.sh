#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/btop"
install -Dm755 "$dir/bin/btop" "$PKG/usr/bin/btop"
if [ -d "$dir/themes" ]; then
    mkdir -p "$PKG/usr/share/btop/themes"
    cp -a "$dir/themes/"* "$PKG/usr/share/btop/themes/"
fi
