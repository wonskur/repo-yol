#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/pkgconf-2.3.0"
./configure --prefix=/usr --disable-static
make -j"$JOBS"
make DESTDIR="$PKG" install
ln -sf pkgconf "$PKG/usr/bin/pkg-config"
