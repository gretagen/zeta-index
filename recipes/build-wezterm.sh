#!/bin/sh
# build-wezterm.sh -- wezterm ships no install target, so the Makefile's
# four build products and the desktop assets are placed by hand.
set -e

# Same three as build-niri.sh: the packaged rustc defaults to
# x86_64-linux-gnu-gcc and this host only has gcc, and some .pc files
# (glib, and anything Requires'ing it) sit in lib64.
export PKG_CONFIG_PATH="/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=gcc
export CC=gcc

# GitHub's tarballs omit submodules and the toolchain's clone is depth-1
# of the default branch, so pin the commit here and pull the four
# submodules the bundled freetype build needs on disk (zlib, libpng,
# freetype2) plus harfbuzz. The fetch is a no-op when the shallow clone
# already has the commit, which it does while master sits there.
git fetch --depth 1 origin d3ea91de7c80dbf1d4833c1e636ca4c9efe42630
git checkout --force d3ea91de7c80dbf1d4833c1e636ca4c9efe42630
git submodule update --init --recursive --depth 1

# .tag is what wezterm-version/build.rs reads; without it the version
# falls back to git, which a source tarball does not have.
printf '%s' '20240203.110809.5046fc22.r1021.gd3ea91de' > .tag

# distro-defaults switches off wezterm's own update check. The other
# defaults (vendored-fonts, wayland) are wanted as-is: vendoring means
# JetBrains Mono and Roboto ship inside the binary, so wezterm starts
# without any font package installed.
cargo build --release --locked -p wezterm -p wezterm-mux-server -p strip-ansi-escapes
cargo build --release --locked -p wezterm-gui --features distro-defaults

install -Dm755 target/release/wezterm            "$DESTDIR/usr/bin/wezterm"
install -Dm755 target/release/wezterm-gui        "$DESTDIR/usr/bin/wezterm-gui"
install -Dm755 target/release/wezterm-mux-server "$DESTDIR/usr/bin/wezterm-mux-server"
install -Dm755 target/release/strip-ansi-escapes "$DESTDIR/usr/bin/strip-ansi-escapes"

install -Dm644 assets/wezterm.desktop "$DESTDIR/usr/share/applications/wezterm.desktop"
# the desktop entry asks for Icon=org.wezfurlong.wezterm
install -Dm644 assets/icon/wezterm-icon.svg \
    "$DESTDIR/usr/share/icons/hicolor/scalable/apps/org.wezfurlong.wezterm.svg"
install -Dm644 assets/wezterm.appdata.xml \
    "$DESTDIR/usr/share/metainfo/org.wezfurlong.wezterm.metainfo.xml"

install -Dm644 assets/shell-completion/bash "$DESTDIR/usr/share/bash-completion/completions/wezterm"
install -Dm644 assets/shell-completion/zsh  "$DESTDIR/usr/share/zsh/site-functions/_wezterm"
install -Dm644 assets/shell-completion/fish "$DESTDIR/usr/share/fish/vendor_completions.d/wezterm.fish"
