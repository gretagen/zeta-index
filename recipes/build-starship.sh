#!/bin/sh
# starship 1.28.1: mirror Arch's build (fetch the locked crate set,
# then a frozen release build; CFLAGS carries -ffat-lto-objects so the
# LTO objects stay readable for backtraces). Completions come from the
# built binary — the release tarball ships none.
set -e

export CARGO_TARGET_DIR=target
export CFLAGS="${CFLAGS:-} -ffat-lto-objects"
# cc-rs (used by cargo build scripts) defaults to `cc`, which this host
# does not have; point it at gcc explicitly. Same for the final link:
# rustc's target-prefixed x86_64-linux-gnu-gcc does not exist here.
export CC=gcc
export CXX=g++
export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=gcc

cargo fetch --locked
cargo build --release --frozen

install -Dm755 target/release/starship "$DESTDIR/usr/bin/starship"
install -Dm644 LICENSE "$DESTDIR/usr/share/licenses/starship/LICENSE"

mkdir -p "$DESTDIR/usr/share/bash-completion/completions" \
         "$DESTDIR/usr/share/elvish/lib" \
         "$DESTDIR/usr/share/fish/vendor_completions.d" \
         "$DESTDIR/usr/share/zsh/site-functions"
./target/release/starship completions bash > "$DESTDIR/usr/share/bash-completion/completions/starship"
./target/release/starship completions elvish > "$DESTDIR/usr/share/elvish/lib/starship.elv"
./target/release/starship completions fish > "$DESTDIR/usr/share/fish/vendor_completions.d/starship.fish"
./target/release/starship completions zsh > "$DESTDIR/usr/share/zsh/site-functions/_starship"
