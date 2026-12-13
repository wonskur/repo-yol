#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/fd-v10.2.0-x86_64-unknown-linux-musl"
install -Dm755 "$dir/fd" "$PKG/usr/bin/fd"
install -Dm644 "$dir/fd.1" "$PKG/usr/share/man/man1/fd.1"
