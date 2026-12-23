#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/dust-v1.2.8-x86_64-unknown-linux-musl"
install -Dm755 "$dir/dust" "$PKG/usr/bin/dust"
