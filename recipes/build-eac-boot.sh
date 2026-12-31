#!/bin/sh
# eac-boot 1.2.0: install the one-shot EAC BootNext helper.
#
# There is no compilation. The package is a single shell script: it finds
# the CachyOS EAC firmware entry and arms BootNext for a single reboot,
# points first-time setups at build-eac-initramfs (missing initramfs is
# a kernel panic), then prints a hint. The admin restarts; the script
# does not, so the reboot after a gaming session falls back to Limine.
#
# The script lands in /usr/bin rather than the /usr/local/bin path of the
# original hand install: package-owned executables belong under /usr,
# /usr/local is reserved for the admin's own files, and the old copy at
# /usr/local/bin/eac-boot shadows /usr/bin in PATH so it must be removed
# when this package is provided.
set -e

install -Dm755 eac-boot \
    "$DESTDIR/usr/bin/eac-boot"
