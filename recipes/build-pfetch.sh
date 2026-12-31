#!/bin/sh
# pfetch 3.1.1: cargo workspace; only the root crate ships a binary
# (pfetch-extractor is a proc-macro lib, pfetch-logo-parser a lib), so
# installing target/release/pfetch is the whole payload. No runtime data
# files: logos are compiled into the parser crate.
set -e

# The packaged rustc defaults to x86_64-linux-gnu-gcc; this host only
# has gcc (same fix as build-niri.sh). CC too: the bundled-sqlite feature
# builds sqlite3-src through cc-rs, which probes for `cc` by name and
# this host ships no cc symlink.
export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=gcc
export CC=gcc

cargo build --release --locked

install -Dm755 target/release/pfetch "$DESTDIR/usr/bin/pfetch"
