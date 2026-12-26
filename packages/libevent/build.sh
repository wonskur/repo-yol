#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/libevent-2.1.12-stable"
./configure --prefix=/usr --disable-static
make -j"$JOBS"
make DESTDIR="$PKG" install
