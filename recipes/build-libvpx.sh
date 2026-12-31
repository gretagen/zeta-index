#!/bin/sh
# libvpx 1.17.0: upstream configure (not autotools). CC/CXX explicit
# (no cc symlink on this host). Shared build, no tests/docs.
# DESTDIR is exported by zeta-makepkg; prefix comes from configure.
set -e

CC=gcc CXX=g++ ./configure \
    --prefix=/usr \
    --target=x86_64-linux-gcc \
    --enable-shared \
    --disable-static \
    --disable-unit-tests \
    --disable-docs

make -j"$(nproc 2>/dev/null || echo 4)"
make install DESTDIR="$DESTDIR"
