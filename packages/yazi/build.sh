#!/usr/bin/env bash
set -euo pipefail

dir="$SRC/yazi-x86_64-unknown-linux-musl"
install -Dm755 "$dir/yazi" "$PKG/usr/bin/yazi"
install -Dm755 "$dir/ya" "$PKG/usr/bin/ya"
