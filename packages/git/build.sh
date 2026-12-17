#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/git-2.47.1"
make prefix=/usr GIT_VERSION=2.47.1 NO_TCLTK=1 NO_OPENSSL=1 NO_GETTEXT=1 CFLAGS="-std=gnu17 -O2" -j"$JOBS"
make prefix=/usr GIT_VERSION=2.47.1 NO_TCLTK=1 NO_OPENSSL=1 NO_GETTEXT=1 CFLAGS="-std=gnu17 -O2" DESTDIR="$PKG" install
