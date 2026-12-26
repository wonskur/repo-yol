#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/zstd-1.6.0"
make -j"$JOBS"
make PREFIX=/usr DESTDIR="$PKG" install
