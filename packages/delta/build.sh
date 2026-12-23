#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/delta-0.25.0-x86_64-unknown-linux-musl"
install -Dm755 "$dir/delta" "$PKG/usr/bin/delta"
