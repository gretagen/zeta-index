#!/bin/sh
# efivar 39: build, install, then add the man pages upstream ships
# already rendered.
#
# ENABLE_DOCS=0 keeps make out of docs/ entirely. docs/Makefile's `all`
# depends on MAN1TARGETS, which includes efisecdb.1, and that file is the
# only generated page: docs/.gitignore lists it, and rules.mk builds it
# with `$(MANDOC) -mdoc -Tman -Ios=Linux`. mandoc is neither installed
# nor in the index, so letting make near docs/ would fail the build. Every
# other page (efivar.1 plus the library .3 pages) ships pre-rendered and
# is installed directly below instead.
#
# LIBDIR=/usr/lib overrides defaults.mk, which sets LIBDIR ?=
# $(PREFIX)/lib64. PCDIR is derived as $(LIBDIR)/pkgconfig, and
# pkg-config only searches /usr/lib/pkgconfig:/usr/share/pkgconfig on this
# host, so an upstream-default build would put efivar.pc somewhere nothing
# finds it, and would drop three shared libraries into /usr/lib64.
#
# This recipe uses build_system = "custom" rather than "make" for that
# reason: builder.lua's make branch runs `make -j<n> <args>` and then
# `make install DESTDIR=...` with no args, so a LIBDIR passed through
# configure_args would reach the build but silently not the install.
set -e

# ERRORS= clears upstream's default -Werror. efivar 39 is from January
# 2024 and this host has gcc 16.2.0, so guid.c fails first:
# `tmp = bsearch(...)` assigns bsearch's `const void *` return to a
# non-const pointer, which gcc 16 reports as -Werror=discarded-qualifiers
# (same at guid.c:205 for efi_name_to_guid). Both are benign.
#
# It is cleared wholesale rather than with
# -Wno-error=discarded-qualifiers because guid.c is only the first file
# to be compiled that trips a newer diagnostic, and a targeted fix would
# just uncover the next one, each occurrence costing a full rebuild since
# zeta-makepkg has no resume mode. Dropping -Werror is the normal distro
# approach when packaging a release against a newer toolchain. WARNINGS
# stays on, so the diagnostics are still printed, just not fatal.
make ENABLE_DOCS=0 LIBDIR=/usr/lib ERRORS=
make install DESTDIR="$DESTDIR" ENABLE_DOCS=0 LIBDIR=/usr/lib ERRORS=

install -d -m 755 "$DESTDIR/usr/share/man/man1" "$DESTDIR/usr/share/man/man3"
install -m 644 docs/efivar.1 "$DESTDIR/usr/share/man/man1/"
# Upstream's MAN3TARGETS lists 29 of the 31 .3 files it ships; the two it
# omits are efidp_make_generic (internal, absent from the public header)
# and efi_id_guid_to_guid (public, apparently just missed). Installing all
# shipped pages keeps the glob simple and covers the public one.
install -m 644 docs/*.3 "$DESTDIR/usr/share/man/man3/"
