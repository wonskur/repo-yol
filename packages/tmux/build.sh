#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/tmux-3.5a"
./configure --prefix=/usr
make -j"$JOBS"
make DESTDIR="$PKG" install
