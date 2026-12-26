#!/usr/bin/env bash
set -euo pipefail

install -Dm755 "$SRC/zoxide" "$PKG/usr/bin/zoxide"
install -Dm644 "$SRC/man/man1/zoxide.1" "$PKG/usr/share/man/man1/zoxide.1"
