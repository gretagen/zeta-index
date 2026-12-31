#!/bin/sh
# haliade-eac 1.1.0: lay down the mkinitcpio install hook that repairs the
# circular-symlink bug in add_file(), the EAC-specific mkinitcpio config
# that activates it, and the one-shot build helper.
#
# There is no compilation. The three files are the package: a shell install
# hook, a shell helper, and a config. They are installed with the exact
# modes mkinitcpio and the shell expect (hooks and helpers executable,
# config world-readable).
#
# The install hook lives in /usr/lib/initcpio/install rather than
# /etc/initcpio/install because it is package-owned, not an admin
# override; mkinitcpio searches both. The config shadows nothing: the
# normal Haliade initramfs uses /etc/mkinitcpio.conf and never reads
# this file.
#
# The helper is also linked at /usr/bin/build-eac-initramfs: without an
# initramfs for the EAC kernel every machine kernel-panics on first boot
# into the entry, so the command eac-boot tells the user to run must be
# on PATH. Relative link, one copy under /usr/lib/haliade.
set -e

install -Dm755 haliade-eac-fix \
    "$DESTDIR/usr/lib/initcpio/install/haliade-eac-fix"
install -Dm644 mkinitcpio-eac.conf \
    "$DESTDIR/etc/mkinitcpio-eac.conf"
install -Dm755 build-eac-initramfs.sh \
    "$DESTDIR/usr/lib/haliade/build-eac-initramfs.sh"
mkdir -p "$DESTDIR/usr/bin"
ln -s ../lib/haliade/build-eac-initramfs.sh \
    "$DESTDIR/usr/bin/build-eac-initramfs"
