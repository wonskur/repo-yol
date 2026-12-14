#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/less-668"
./configure --prefix=/usr
make -j"$JOBS"
make DESTDIR="$PKG" install
