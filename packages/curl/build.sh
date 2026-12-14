#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/curl-8.11.1"
./configure \
    --prefix=/usr \
    --with-openssl \
    --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt \
    --disable-static
make -j"$JOBS"
make DESTDIR="$PKG" install
