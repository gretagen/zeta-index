#!/bin/sh
# nodejs 26.14.0: drop the official tree onto /usr (bin, lib, include,
# share are already FHS-shaped) and tuck the loose docs into
# share/doc/node. DESTDIR is exported by zeta-makepkg.
set -e

mkdir -p "$DESTDIR/usr"
cp -a bin include lib share "$DESTDIR/usr/"
mkdir -p "$DESTDIR/usr/share/doc/node"
cp -a CHANGELOG.md LICENSE README.md "$DESTDIR/usr/share/doc/node/"
