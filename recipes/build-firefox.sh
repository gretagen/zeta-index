#!/bin/sh
# build-firefox.sh: remap Mozilla's official binary layout into FHS.
# builder.lua extracts the tarball and cds into its single top dir (firefox/),
# so cwd already holds the payload. No compilation happens: the "build" is a
# layout change plus the launcher symlink and desktop entry. DESTDIR is
# injected by builder.lua's custom branch.
set -e

mkdir -p "$DESTDIR/usr/lib/firefox" "$DESTDIR/usr/bin" "$DESTDIR/usr/share/applications"
cp -a . "$DESTDIR/usr/lib/firefox/"
ln -s ../lib/firefox/firefox "$DESTDIR/usr/bin/firefox"
cp "$(dirname "$0")/firefox.desktop" "$DESTDIR/usr/share/applications/firefox.desktop"
