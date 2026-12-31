#!/bin/sh
# vis at Arch's pinned commit 4f482fe. VERSION is passed to make: the
# tarball has no .git, so the Makefile would fall back to its
# "v0.9-git" placeholder and lose the pinned revision (it also feeds
# the man page substitution). lpeg must already be installed on the
# host (provide lpeg first): configure probes pkg-config lpeg and
# links it for the built-in lpeg that the lexers require at runtime.
set -e

./configure --prefix=/usr --disable-tre
make -j"$(nproc)" VERSION=v0.9.r551.g4f482fe5
env DESTDIR="$DESTDIR" make install VERSION=v0.9.r551.g4f482fe5

# System-wide default config: make install only puts visrc.lua under
# /usr/share/vis; Arch also ships it in /etc/vis (its backup= entry).
install -Dm644 lua/visrc.lua "$DESTDIR/etc/vis/visrc.lua"
