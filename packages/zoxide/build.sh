#!/usr/bin/env bash
set -euo pipefail

install -Dm755 "$SRC/zoxide" "$PKG/usr/bin/zoxide"
mkdir -p "$PKG/usr/share/man"
cp -a "$SRC/man/"* "$PKG/usr/share/man/"
