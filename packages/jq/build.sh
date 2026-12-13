#!/usr/bin/env bash
set -euo pipefail

install -Dm755 "$SRC/jq-linux-amd64" "$PKG/usr/bin/jq"
