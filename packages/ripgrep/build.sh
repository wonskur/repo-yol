#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/ripgrep-14.1.1-x86_64-unknown-linux-musl"
install -Dm755 "$dir/rg" "$PKG/usr/bin/rg"
install -Dm644 "$dir/doc/rg.1" "$PKG/usr/share/man/man1/rg.1"
