#!/bin/sh
# build-rustdesk.sh -- rustdesk has no install target; build.py does the
# same two steps (inline-sciter, then cargo with the `inline` feature)
# before it starts packaging debs, which we do not want here.
set -e

# As in build-niri.sh: the packaged rustc defaults to
# x86_64-linux-gnu-gcc, which this host does not have, and epoxy.pc
# (required by gdk-3.0, which gdk-sys wants) sits in lib64 while
# pkg-config's default path is only /usr/lib/pkgconfig.
export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=gcc
export CC=gcc
export PKG_CONFIG_PATH="/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

# GCC 13+ no longer pulls <cstdint> in transitively, and webm-sys's
# vendored libwebm uses uint32_t/uint64_t without including it (the
# compiler even says so). Force-including it fixes that and any other
# crate with the same gap, without patching the cargo registry cache.
export CXXFLAGS="-include cstdint"

# As in build-niri.sh: bindgen (kcp-sys, scrap) loads libclang but does
# not get clang's builtin headers, so stddef.h is not found. This host's
# clang is 21, under llvm21.
export LIBCLANG_PATH=/usr/lib/llvm21/lib
export BINDGEN_EXTRA_CLANG_ARGS="-I/usr/lib/llvm21/lib/clang/21/include"

# libsodium-sys otherwise builds its bundled copy and then cannot find
# the static library it produced. Point it at the system one instead:
# /usr/lib/libsodium.a ships with libsodium-1.0.22-2.
export SODIUM_LIB_DIR=/usr/lib

# GitHub tarballs omit git submodules, and libs/hbb_common is one of
# them (the workspace cannot even load without it). The toolchain's git
# clone is depth-1 of the default branch, so pin the tag here; the fetch
# is a no-op when the clone already has it.
git fetch --depth 1 origin refs/tags/1.5.5
git checkout --force FETCH_HEAD
git submodule update --init --recursive --depth 1

# Inlines common.css / index.html into the sciter UI resources. The
# non-flutter path always runs it (build.py: "if not flutter").
python3 res/inline-sciter.py

# `inline` selects the sciter UI. `linux-pkg-config` makes magnum-opus
# and scrap use pkg-config instead of demanding VCPKG_ROOT, which is
# how upstream builds it (their Dockerfile installs vcpkg). hwcodec,
# vram and drm stay off: extra system libraries, runtime opt-in anyway.
cargo build --locked --release --features inline,linux-pkg-config

install -Dm755 target/release/rustdesk "$DESTDIR/usr/bin/rustdesk"
install -Dm644 res/rustdesk.desktop "$DESTDIR/usr/share/applications/rustdesk.desktop"
install -Dm644 res/rustdesk-link.desktop "$DESTDIR/usr/share/applications/rustdesk-link.desktop"
install -Dm644 res/128x128.png "$DESTDIR/usr/share/icons/hicolor/128x128/apps/rustdesk.png"
