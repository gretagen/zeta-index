#!/bin/sh
# sbsigntools 0.9.5: generate the autotools files, configure, build and
# install the six signing tools plus their manual pages.
#
# The tarball ships no generated `configure`, only autogen.sh, so the
# autotools files have to be produced here. autogen.sh itself cannot be
# run as-is: it opens with `git submodule init` and `git submodule
# update`, which fail because a tarball has no .git, then rewrites
# AUTHORS and ChangeLog out of `git log`. Those steps exist only to
# prepare a git checkout, and lib/ccan is already vendored in this
# tarball, so nothing downstream needs them. What is left is the four
# automake invocations at the end of autogen.sh, run directly here in
# the same order.
#
# CFLAGS="-O2 -Wno-error" reaches the compile after src/Makefile.am's
# common_CFLAGS. Automake's rule is
#   $(CC) $(sbsign_CPPFLAGS) $(CPPFLAGS) $(sbsign_CFLAGS) $(CFLAGS)
# and common_CFLAGS carries -Werror, so the later -Wno-error wins: for
# two options of equal specificity GCC takes the last one. NixOS passes
# -Wno-error=unused-but-set-variable and Alpine passes -Wno-error for
# the same reason, gcc 16 against a 2023 release. WARNINGS stay on, gcc
# still prints everything, it just does not abort.
#
# gnu-efi has to be provided on the host first: configure.ac probes
# absolute paths for crt0-efi-$(EFI_ARCH).o and errors out with
# "cannot find the gnu-efi crt path", and src/efivars.h includes
# <efi/efi.h>, whose binding header lives at
# /usr/include/efi/x86_64/efibind.h.
set -e

aclocal
autoheader
autoconf
automake --add-missing -Wno-portability

./configure --prefix=/usr CFLAGS="-O2 -Wno-error"

make -j"$(nproc)"
make install DESTDIR="$DESTDIR"
