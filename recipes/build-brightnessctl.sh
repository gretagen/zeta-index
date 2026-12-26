#!/bin/sh
# brightnessctl 0.5.1: ENABLE_SYSTEMD=1 on both lines, as Arch does —
# the stock make flow would only pass it to the build, not the install.
# CC=gcc because this host has no /usr/bin/cc symlink. The sd-bus.h
# include comes from elogind (this is a dinit/elogind system; the
# installed systemd construct ships no headers), so CPPFLAGS carries the
# extra -I through the Makefile's `CPPFLAGS += -DENABLE_SYSTEMD` append.
set -e
CPPFLAGS="-I/usr/include/elogind" make CC=gcc ENABLE_SYSTEMD=1
CPPFLAGS="-I/usr/include/elogind" make CC=gcc ENABLE_SYSTEMD=1 DESTDIR="$DESTDIR" install
install -Dm644 LICENSE "$DESTDIR/usr/share/licenses/brightnessctl/LICENSE"
