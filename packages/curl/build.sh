#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/curl-8.24.0"
./configure \
    --prefix=/usr \
    --with-openssl \
    --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt \
    --without-libpsl \
    --disable-static
make -j"$JOBS"
make DESTDIR="$PKG" install
