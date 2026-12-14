#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$PKG/usr"
cp -a "$SRC/python/." "$PKG/usr/"
ln -sf python3 "$PKG/usr/bin/python"
