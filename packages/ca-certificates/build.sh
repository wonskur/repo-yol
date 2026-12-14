#!/usr/bin/env bash
set -euo pipefail

install -Dm644 "$SRC/cacert.pem" "$PKG/etc/ssl/certs/ca-certificates.crt"
ln -sf certs/ca-certificates.crt "$PKG/etc/ssl/cert.pem"
