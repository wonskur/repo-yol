#!/usr/bin/env bash
set -euo pipefail

cd "$SRC/rust-1.101.0-x86_64-unknown-linux-gnu"
./install.sh --destdir="$PKG" --prefix=/usr --without=rust-docs
rm -f "$PKG/usr/lib/rustlib/uninstall.sh" "$PKG/usr/lib/rustlib/install.log" "$PKG/usr/lib/rustlib/manifest-"*
