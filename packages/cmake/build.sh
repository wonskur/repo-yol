#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$PKG/usr"
cp -a "$SRC/cmake-4.5.1-linux-x86_64/." "$PKG/usr/"
