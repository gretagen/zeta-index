#!/bin/sh
# libgnomekbd 1:3.28.1-1: apply Arch's meson fixes (the patch lives
# next to the recipe, hence dirname "$0"), then a stock meson build.
set -e

patch -p1 < "$(dirname "$0")/libgnomekbd-meson.patch"

# introspection off: g-ir-scanner's shebang points at /usr/sbin/python3,
# which this host does not have (the same trap libmypaint hit); vapi
# generation consumes the gir, so it goes with it. Nothing here needs
# either at runtime.
meson setup build --prefix=/usr --libdir=/usr/lib \
  --buildtype=release --wrap-mode=nodownload \
  -D introspection=false -D vapi=false
ninja -C build
DESTDIR="$DESTDIR" ninja -C build install
