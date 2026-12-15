#!/bin/sh
# enchant 2.8.21: plain autotools. The dist tarball ships a generated
# configure (no bootstrap, no gnulib submodule) and ships broker.c,
# enchant.c, enchant-lsmod.c and util.c each newer than its .vala source,
# so make never re-runs Vala and valac is not needed.
set -e

# PKG_CONFIG_PATH is the reason this is a script instead of configure_args.
# This host keeps a handful of .pc files in /usr/lib64/pkgconfig -- zlib.pc
# among them -- while pkg-config's built-in path is only
# "/usr/lib/pkgconfig:/usr/share/pkgconfig". enchant's configure needs
# gio-2.0, whose Requires.private lists zlib, so configure dies with
#   Package 'zlib', required by 'gio-2.0', not found
# PKG_CONFIG_PATH is searched *before* the built-in path rather than
# instead of it, so pointing it at lib64 reaches those files and still
# finds glib-2.0.pc, hunspell.pc and everything else in /usr/lib. On a
# host without /usr/lib64 the entry simply does not exist and is ignored.
export PKG_CONFIG_PATH=/usr/lib64/pkgconfig

./configure --prefix=/usr --disable-static
make -j"$(nproc 2>/dev/null || echo 4)"

# The provider is a libtool module that automake installs through
#   libtool --mode=install install enchant_hunspell.la <destdir>
# and that command looks for .libs/enchant_hunspell.lai. The build-time
# link never leaves one behind for this module (the non-module
# libenchant-2 does get one), and the install-time relink -- which runs
# because the provider linked against the build-tree libenchant-2.la --
# does not create it either, so the rule dies with
#   install: cannot stat '.libs/enchant_hunspell.lai'
# Seeding it from the .la lets the rule find its file; libtool rewrites
# the copy it installs anyway, and every .la is dropped from the payload
# below because the nemesis payload shipped none.
for f in providers/*.la; do
  [ -f "$f" ] || continue
  cp "$f" "providers/.libs/$(basename "$f" .la).lai"
done

make install DESTDIR="$DESTDIR"

# libtool metadata only; enchant-2.pc is what consumers link through.
find "$DESTDIR" -name '*.la' -delete
