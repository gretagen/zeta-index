#!/bin/sh
# luakit 2.4.0: plain make. VERSION=2.4.0 overrides getversion.sh
# (github archives carry its export-subst commit hash, not the tag).
# USE_LUAJIT/LUA_PKG_NAME stay at their defaults — config.mk prefers
# luajit, which is what we want and what's installed. DESTDIR is
# exported by zeta-makepkg; PREFIX must be forced to /usr (default is
# /usr/local) since it also bakes LUAKIT_INSTALL_PATH into
# buildopts.h.
set -e

# CC=gcc: make's builtin CC=cc defeats config.mk's `CC ?= gcc`, and
# this host has no cc symlink (known quirk).
make CC=gcc VERSION=2.4.0 PREFIX=/usr -j"$(nproc 2>/dev/null || echo 4)"
make CC=gcc install VERSION=2.4.0 PREFIX=/usr DESTDIR="$DESTDIR"
