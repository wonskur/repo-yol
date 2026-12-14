#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/wtf-main"
CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o "$PKG/usr/bin/wtf" .
