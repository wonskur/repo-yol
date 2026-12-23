#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/hyperfine-v2.0.0-x86_64-unknown-linux-musl"
install -Dm755 "$dir/hyperfine" "$PKG/usr/bin/hyperfine"
install -Dm644 "$dir/hyperfine.1" "$PKG/usr/share/man/man1/hyperfine.1"
