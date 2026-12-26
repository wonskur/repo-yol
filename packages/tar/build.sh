#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/tar-1.35"
FORCE_UNSAFE_CONFIGURE=1 ./configure --prefix=/usr
make -j"$JOBS"
make DESTDIR="$PKG" install
