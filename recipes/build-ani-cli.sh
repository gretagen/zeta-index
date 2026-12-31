#!/bin/sh
# ani-cli 5.2: install the script and its man page, same as the AUR
# package.
set -e
install -Dm755 ./ani-cli "$DESTDIR/usr/bin/ani-cli"
install -Dm644 ./ani-cli.1 "$DESTDIR/usr/share/man/man1/ani-cli.1"
