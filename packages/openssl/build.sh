#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/openssl-3.4.1"
./Configure --prefix=/usr --openssldir=/etc/ssl --libdir=lib shared zlib-dynamic
make -j"$JOBS"
make DESTDIR="$PKG" install_sw
