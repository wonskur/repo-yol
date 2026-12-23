#!/usr/bin/env bash
set -euo pipefail

install -Dm755 "$SRC/duf" "$PKG/usr/bin/duf"
install -Dm644 "$SRC/duf.1" "$PKG/usr/share/man/man1/duf.1"
