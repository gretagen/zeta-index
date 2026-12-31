#!/bin/sh
# librespot 0.8.0: cargo build --locked against the tag's Cargo.lock.
# Default features (native-tls, rodio-backend, with-libmdns) link the
# system OpenSSL and ALSA.
#
# CC=gcc is load bearing, not belt and braces: openssl-sys unconditionally
# runs cc::Build::try_expand() over build/expando.c to read
# OPENSSL_VERSION_NUMBER, and panics with "Header expansion error" if the
# preprocessor is missing. cc-rs falls back to the literal path `cc` when
# CC is unset (it only probes gcc on Solaris/illumos), and this host has no
# /usr/bin/cc. Same fix as luakit and hyfetch.
set -e

export CC=gcc
cargo build --release --locked

install -D -m 755 target/release/librespot "$DESTDIR/usr/bin/librespot"
