#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/git-2.47.1"
make prefix=/usr NO_TCLTK=1 -j"$JOBS"
make prefix=/usr NO_TCLTK=1 DESTDIR="$PKG" install
