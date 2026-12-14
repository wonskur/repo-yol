#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/make-4.4.1"
./configure --prefix=/usr
make -j"$JOBS"
make DESTDIR="$PKG" install
