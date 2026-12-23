#!/usr/bin/env bash
set -euo pipefail

install -Dm755 "$SRC/yq_linux_amd64" "$PKG/usr/bin/yq"
install -Dm644 "$SRC/yq.1" "$PKG/usr/share/man/man1/yq.1"
