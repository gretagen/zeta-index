#!/bin/sh
# lavat 3.0.0: one 654-line C file with termbox2 vendored as termbox.h,
# so make only needs a compiler.
#
# CC=gcc is load bearing, not belt and braces: this host has no cc
# symlink anywhere, so make's built-in CC=cc resolves to nothing and the
# build dies on its very first line. Same class of problem as gdisk's
# baked-in CXX, and the same fix cbonsai/cpufetch/libsass already use.
#
# PREFIX carries $DESTDIR instead of passing DESTDIR= because upstream's
# makefile has no DESTDIR support at all: its install rule is literally
# `mkdir -p $(PREFIX)/bin` then `install lavat $(PREFIX)/bin/lavat`, so
# DESTDIR= would be ignored outright and the file would land in the real
# /usr/bin.
set -e

make CC=gcc
make install CC=gcc PREFIX="$DESTDIR/usr"
