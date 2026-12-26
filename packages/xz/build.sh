#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/xz-5.8.5"
./configure --prefix=/usr --disable-static
make -j"$JOBS"
make DESTDIR="$PKG" install
