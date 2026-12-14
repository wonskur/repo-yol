#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$PKG/usr"
cp -a "$SRC/nvim-linux-x86_64/." "$PKG/usr/"
