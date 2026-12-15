#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/gcc-14.2.0"
./contrib/download_prerequisites

mkdir -p build
cd build
../configure \
    --prefix=/usr \
    --enable-languages=c,c++ \
    --disable-multilib \
    --disable-bootstrap \
    --disable-libsanitizer \
    --disable-nls
make -j"$JOBS"
make DESTDIR="$PKG" install-strip
