#!/bin/sh
# harfbuzz-icu: build harfbuzz with its ICU backend and keep only the
# separate harfbuzz-icu module. -Dicu=enabled forces the module even
# though icu would be auto-detected anyway, and icu_builtin stays at its
# default of false, which is exactly what makes harfbuzz split ICU
# support out into libharfbuzz-icu.so instead of folding it into
# libharfbuzz.so.0 -- the main harfbuzz package owns that file and must
# not gain a second copy of it here.
#
# tests/docs/utilities/introspection are off because none of them end up
# in this payload and they drag in gtk-doc, cairo and gobject-introspection
# respectively. --libdir=lib is pinned for the same reason CMAKE_INSTALL_LIBDIR
# is pinned on slop: this host's defaults have been known to say lib64, and
# the libharfbuzz-icu.so.0 webkit links has to land where ldconfig already
# looks.
#
# DESTDIR is exported by zeta-makepkg. Everything the build installs is
# then pruned back down to the two paths this construct owns.
set -e

meson setup build \
  --prefix=/usr \
  --libdir=lib \
  -Dicu=enabled \
  -Dtests=disabled \
  -Ddocs=disabled \
  -Dutilities=disabled \
  -Dintrospection=disabled
ninja -C build
DESTDIR="$DESTDIR" ninja -C build install

usr="$DESTDIR/usr"
# Keep only usr/lib/libharfbuzz-icu* and usr/include/harfbuzz/hb-icu.h.
find "$usr" -mindepth 1 -maxdepth 1 ! -name lib ! -name include -exec rm -rf {} +
find "$usr/lib" -mindepth 1 -maxdepth 1 ! -name 'libharfbuzz-icu*' -exec rm -rf {} +
find "$usr/include" -mindepth 1 -maxdepth 1 ! -name harfbuzz -exec rm -rf {} +
find "$usr/include/harfbuzz" -mindepth 1 ! -name 'hb-icu.h' -delete
