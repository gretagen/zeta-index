#!/bin/sh
# berry 0.1.13: upstream ships a hand-rolled configure (not autotools)
# that stamps pkg_verstr from .git when present and hardcodes 0.1.7 in
# the tarball, so rewrite it to the release version before configuring.
set -e

# freetype2.pc Requires zlib, whose .pc sits in lib64 while pkg-config's
# default path on this system is only /usr/lib/pkgconfig.
export PKG_CONFIG_PATH="/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

sed -i 's/^pkg_verstr="0.1.7"$/pkg_verstr="0.1.13"/' configure
./configure --prefix=/usr
make -j"$(nproc)"
make DESTDIR="$DESTDIR" install
