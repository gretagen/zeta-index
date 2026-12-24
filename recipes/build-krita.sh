#!/bin/sh
# build-krita.sh -- the toolchain's cmake branch cannot set the
# environment, and this configure needs PKG_CONFIG_PATH: exiv2.pc sits
# in /usr/lib64/pkgconfig while pkg-config's default path here is only
# /usr/lib/pkgconfig. Without it FindLibExiv2 falls back to header
# parsing, which exiv2 0.28's "(0U)" version suffix defeats, and the
# version comes out as ".." so find_package_handle_standard_args fails.
set -e

export PKG_CONFIG_PATH="/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

# An imported target hands /usr/include to the compiler as -isystem, and
# with that present GCC cannot find math.h from <cmath> in KoItemToolTip
# (verified: dropping -isystem /usr/include compiles it, dropping the
# plain -I does not). This turns imported includes into plain -I.
cmake -B build -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_LIBDIR=lib -DBUILD_WITH_QT6=ON -DBUILD_TESTING=OFF \
      -DALLOW_UNSTABLE=QT6 -DCMAKE_NO_SYSTEM_FROM_IMPORTED=ON
cmake --build build -j"$(nproc)"
env DESTDIR="$DESTDIR" cmake --install build
