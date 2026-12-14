#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/htop-3.3.0"
./configure --prefix=/usr
make -j"$JOBS"
make DESTDIR="$PKG" install
