#!/bin/sh
# gdisk 1.0.10: a plain Makefile with no install target, so the four
# binaries and their man pages go in by hand.
#
# CXX=g++ on the command line: this host's make is an LFS build with
# CXX=x86_64-lfs-linux-gnu-g++ compiled in as its default, and that
# compiler does not exist. A command-line assignment beats a make
# built-in, so passing it here is enough, nothing needs exporting.
#
# Nothing to disable for ICU, the Linux branch of the Makefile already
# has `#LIBS += -licuio -licuuc` commented out.
set -e

make -j"$(nproc 2>/dev/null || echo 4)" CXX=g++

install -Dm755 gdisk    "$DESTDIR/usr/bin/gdisk"
install -Dm755 cgdisk   "$DESTDIR/usr/bin/cgdisk"
install -Dm755 sgdisk   "$DESTDIR/usr/bin/sgdisk"
install -Dm755 fixparts "$DESTDIR/usr/bin/fixparts"

install -Dm644 gdisk.8    "$DESTDIR/usr/share/man/man8/gdisk.8"
install -Dm644 cgdisk.8   "$DESTDIR/usr/share/man/man8/cgdisk.8"
install -Dm644 sgdisk.8   "$DESTDIR/usr/share/man/man8/sgdisk.8"
install -Dm644 fixparts.8 "$DESTDIR/usr/share/man/man8/fixparts.8"
