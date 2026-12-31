#!/bin/sh
# niri 26.04: cargo workspace, smithay pulled from a pinned git rev in
# Cargo.lock, so the build needs network + git. Ship the binary plus the
# session wrapper, wayland-sessions entry and portal config; the upstream
# systemd user units are deliberately left out (init-agnostic packages).
set -e

# freetype2.pc (pango/cairo stack) Requires zlib, whose .pc sits in lib64
# while pkg-config's default path here is only /usr/lib/pkgconfig.
export PKG_CONFIG_PATH="/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

# The packaged rustc defaults to x86_64-linux-gnu-gcc; this host only has gcc.
export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=gcc
export CC=gcc

# pipewire-sys runs bindgen, which loads libclang from llvm21's private libdir
# and then misses clang's builtin headers (stdbool.h) unless told where they are.
export LIBCLANG_PATH=/usr/lib/llvm21/lib
export BINDGEN_EXTRA_CLANG_ARGS="-I/usr/lib/llvm21/lib/clang/21/include"

cargo build --release --locked

install -Dm755 target/release/niri "$DESTDIR/usr/bin/niri"
install -Dm755 resources/niri-session "$DESTDIR/usr/bin/niri-session"
install -Dm644 resources/niri.desktop "$DESTDIR/usr/share/wayland-sessions/niri.desktop"
install -Dm644 resources/niri-portals.conf "$DESTDIR/usr/share/xdg-desktop-portal/niri-portals.conf"
