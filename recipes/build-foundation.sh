#!/bin/sh
# foundation 0.3.2: the four commands, tower (deploy), capture (ISO
# build), harness and ladder (container sessions), nothing else to build.
set -e

install -Dm755 tower   "$DESTDIR/usr/bin/tower"
install -Dm755 capture "$DESTDIR/usr/bin/capture"
install -Dm755 harness "$DESTDIR/usr/bin/harness"
install -Dm755 ladder  "$DESTDIR/usr/bin/ladder"
