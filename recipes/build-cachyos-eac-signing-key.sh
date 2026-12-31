#!/bin/sh
# cachyos-eac-signing-key 1-2: produce the DER form of the CachyOS EAC CA,
# pin it by fingerprint, and lay down the mkinitcpio post hook that stops
# sbctl double-signing the EAC kernel.
#
# Upstream's PKGBUILD has a build() and a package() and nothing else, so
# this script mirrors both rather than inventing a build system. There is
# no compilation at all: the only transform is PEM to DER, because the
# Secure Boot db and sbctl's custom key slot both want DER while the
# canonical artifact shipped in /usr/share stays PEM for sbverify, which
# reads either.
#
# The fingerprint check is upstream's _fingerprint, copied verbatim. It
# hashes the DER, not the PEM, because DER encoding is canonical: a PEM
# file can be re-wrapped and still be the same certificate, so hashing
# it would pin the formatting instead of the key. This is the one real
# safety property of the package. The CA gets enrolled into firmware db,
# and firmware that trusts it will boot anything signed by it, so a
# silent source swap would be a trust compromise rather than a cosmetic
# one. Failing here aborts before packaging, since the script runs under
# set -e and zeta treats a failing build step as fatal.
#
# The second install destination, /var/lib/sbctl/keys/custom/db/, is
# where sbctl's `enroll-keys --custom` looks for an extra CA to merge
# into db. Dropping the DER there means the documented
# `sbctl enroll-keys --custom` path picks the CachyOS CA up without the
# user copying anything by hand. sbctl is only an optdepend upstream and
# stays one here: the file is inert if sbctl is absent.
#
# The third install, /etc/initcpio/post/sbctl, deliberately shadows
# sbctl's own hook at /usr/lib/initcpio/post/sbctl. mkinitcpio runs
# /etc/initcpio/post/* ahead of the packaged ones, so ours gets first
# refusal. It verifies the image against the CachyOS CA with sbverify and
# exits without signing when the image already carries that signature,
# because Easy Anti-Cheat rejects a kernel with two signatures. Anything
# it does not recognise falls through to sbctl's hook unchanged, so
# ordinary kernels keep getting signed with the user's own key. That
# sbverify call is the whole reason sbsigntools is a declared dep: the
# file is a shell script, so NEEDED-based closure cannot see it and the
# dependency has to be stated rather than discovered.
set -e

FINGERPRINT=2decb6430e3ad1221a4e6fd32000297f13be51dc76ab76f41f26fe44c5e836ad

openssl x509 -in cachyos-eac-ca.crt -outform DER -out cachyos-eac-ca.der

computed=$(sha256sum cachyos-eac-ca.der | cut -d' ' -f1)
if [ "$computed" != "$FINGERPRINT" ]; then
    echo "cachyos-eac-ca.crt does not have the fingerprint $FINGERPRINT" >&2
    exit 1
fi

install -Dm644 -t "$DESTDIR/usr/share/cachyos-eac" \
    cachyos-eac-ca.crt cachyos-eac-ca.der
install -Dm644 cachyos-eac-ca.der \
    "$DESTDIR/var/lib/sbctl/keys/custom/db/cachyos-eac-ca.der"
install -Dm755 sbctl-post-hook "$DESTDIR/etc/initcpio/post/sbctl"
