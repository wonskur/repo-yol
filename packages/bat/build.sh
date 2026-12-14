#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/bat-v0.27.0-x86_64-unknown-linux-musl"
install -Dm755 "$dir/bat" "$PKG/usr/bin/bat"
install -Dm644 "$dir/bat.1" "$PKG/usr/share/man/man1/bat.1"
