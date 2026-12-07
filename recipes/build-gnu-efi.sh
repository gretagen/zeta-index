#!/bin/sh
# gnu-efi 4.0.4: build and install the headers, static libraries, crt0,
# linker script and pkg-config file that consumers compile against.
#
# PREFIX=/usr overrides Make.defaults, which hardcodes `PREFIX := /usr/local`
# with a plain `:=`. A makefile `:=` assignment beats the environment, so
# only a command-line PREFIX= takes effect, and it has to reach both the
# build and the install: gnuefi/Makefile generates gnu-efi.pc during `all`
# by sed-ing @PREFIX@, so a build-time /usr/local would bake the wrong
# prefix into the .pc file, while an install-time /usr/local would put the
# payload in the wrong tree. builder.lua's make branch passes args only to
# the build and never to `make install`, which is why this is
# build_system = "custom".
#
# CFLAGS=-Wno-error lands after upstream's -Werror. Make.defaults sets
# `override CFLAGS = $(EFI_CFLAGS) $(USER_CFLAGS)` with
# `USER_CFLAGS := $(CFLAGS)`, so a command-line CFLAGS is appended, and for
# two options of equal specificity GCC lets the later one win. -Werror
# sits inside EFI_CFLAGS (Make.defaults line 274). gnu-efi is freestanding
# code, so dropping it is the normal distro move: NixOS patches -Werror
# out of Make.defaults entirely. WARNINGS stays on, so gcc still prints
# everything, it just does not abort.
#
# The build names its subdirectories as targets instead of overriding
# SUBDIRS. Overriding SUBDIRS here looks tempting, since the top-level
# default is "lib inc apps" plus gnuefi and apps/ is ~30 demo EFI programs
# (t.efi, bltgrid.efi, route80h.efi, ...) that install to
# $(LIBDIR)/gnuefi/apps. But command-line overrides reach every
# sub-makefile, and lib/Makefile declares its own
# `SUBDIRS = ia32 x86_64 ... runtime` which `libsubdirs` runs mkdir -p on.
# Shadowing it leaves runtime/ missing and the build dies on
# `can't create runtime/rtlock.o`. Naming `lib inc gnuefi` as targets keeps
# the top-level rule `$(SUBDIRS):` doing the work while lib/Makefile still
# sees its own SUBDIRS, and it skips apps/ entirely, so the demo binaries
# are never even compiled.
#
# SUBDIRS is overridden only for the install, where it is safe: the
# top-level `install` loops over $(SUBDIRS), and none of the lib/, inc/ or
# gnuefi/ install targets reference SUBDIRS at all. That is what keeps
# apps/install from copying the demo .efi files into the payload.
#
# Nothing here links against a shared library: the payload is .a archives,
# .o objects, headers, a linker script and gnu-efi.pc, so there is no
# NEEDED set to resolve and deps is empty.
set -e

make PREFIX=/usr CFLAGS=-Wno-error lib inc gnuefi
make install PREFIX=/usr SUBDIRS="lib inc gnuefi" CFLAGS=-Wno-error \
	DESTDIR="$DESTDIR"
