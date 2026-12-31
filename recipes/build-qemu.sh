#!/bin/sh
# build-qemu.sh: QEMU's ./configure wraps meson (feature probes, config-host.h,
# vendored python venv), so builder.lua's plain meson branch cannot drive it.
# DESTDIR is injected by builder.lua's custom branch.
set -e

# pkgconf (2.5.1) only searches /usr/lib/pkgconfig and /usr/share/pkgconfig,
# but several .pc files (zlib, epoxy, ...) live only in /usr/lib64/pkgconfig,
# and gnutls.pc's Requires.private names libtasn1, whose zeta package ships
# neither headers nor a .pc file. Prepending the whole lib64 dir would shadow
# newer /usr/lib copies (libcurl 8.21.0 would lose to 8.14.1 with unresolvable
# brotli requires), so stage lib64-only files as symlinks in a build-local dir.
EXTRA_PC="$(pwd)/.pc-extra"
mkdir -p "$EXTRA_PC"
for pc in /usr/lib64/pkgconfig/*.pc; do
    [ -f "$pc" ] || continue
    base=$(basename "$pc")
    if [ ! -f "/usr/lib/pkgconfig/$base" ] && [ ! -f "/usr/share/pkgconfig/$base" ]; then
        ln -sf "$pc" "$EXTRA_PC/$base"
    fi
done
if [ ! -f /usr/lib/pkgconfig/libtasn1.pc ] && [ ! -f /usr/lib64/pkgconfig/libtasn1.pc ]; then
    cat > "$EXTRA_PC/libtasn1.pc" <<'PCEOF'
prefix=/usr
libdir=/usr/lib
includedir=${prefix}/include

Name: libtasn1
Description: Runtime-only libtasn1 package on this host, stub pc so gnutls.pc resolves
Version: 4.19.0
Libs: -L${libdir} -ltasn1
Cflags: -I${includedir}
PCEOF
fi
export PKG_CONFIG_PATH="$EXTRA_PC${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

# No /usr/bin/cc symlink on this host, only gcc/c++.
./configure \
    --prefix=/usr \
    --cc=/usr/bin/gcc --cxx=/usr/bin/c++ \
    --target-list=x86_64-softmmu,x86_64-linux-user \
    --disable-docs \
    --enable-gtk \
    --enable-sdl \
    --enable-slirp \
    --enable-vnc \
    --disable-af-xdp \
    --disable-werror \
    --enable-strip \
    --python=/usr/bin/python3

ninja -C build
DESTDIR="$DESTDIR" ninja -C build install
