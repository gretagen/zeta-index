#!/bin/sh
# wallust 3.5.2: pure Rust, so there is nothing to link beyond libc.
#
# The upstream Makefile is used instead of zeta's cargo branch because
# it also installs the pre-generated man pages and the shell
# completions, which the cargo branch knows nothing about: it only ever
# copies target/release/<name> into usr/bin.
#
# PREFIX=/usr is required, the Makefile defaults to /usr/local. Unlike
# lavat's makefile this one is genuinely DESTDIR-aware, its rules are
# literally mkdir -p $(DESTDIR)$(PREFIX)/bin and cp to
# $(DESTDIR)$(MANPREFIX)/man1, so passing both variables on the command
# line is enough and no workaround is needed. Command-line assignments
# also override the Makefile's PREFIX ?= and MANPREFIX ?= defaults.
# CC=gcc is load bearing: wallust's tree is not pure Rust after all, the
# image crate's PNG path reaches flate2 and then libz-sys, which is a C
# crate that runs cc-rs. cc-rs defaults to the tool name "cc" and this
# host has no cc symlink anywhere, so the build dies compiling libz-sys
# with "failed to find tool cc". Same gap as lavat. CC also covers
# libgit2-sys, which vergen-git2 pulls in as a build dependency and
# which likewise compiles bundled C.
export CC=gcc

make PREFIX=/usr DESTDIR="$DESTDIR" install
