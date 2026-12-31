#!/bin/sh
# lpeg 1.1.0 for the system lua (5.5): the upstream makefile hardcodes
# its own include path, so CFLAGS is overridden with pkg-config's lua
# cflags. The makefile emits lpeg.so; liblpeg.so is the name link-time
# consumers look for (vis's configure runs -llpeg), so both names are
# installed. lpeg.pc is hand-written: upstream ships none.
set -e

make linux CC=gcc CFLAGS="-O2 -std=c99 -fPIC $(pkg-config --cflags lua)"

mkdir -p "$DESTDIR/usr/lib/lua/5.5" "$DESTDIR/usr/lib/pkgconfig"
install -Dm755 lpeg.so "$DESTDIR/usr/lib/liblpeg.so"
install -Dm755 lpeg.so "$DESTDIR/usr/lib/lua/5.5/lpeg.so"

cat > "$DESTDIR/usr/lib/pkgconfig/lpeg.pc" <<'EOF'
prefix=/usr
libdir=${prefix}/lib
includedir=${prefix}/include

Name: lpeg
Description: Pattern-matching library for Lua
Version: 1.1.0
Libs: -L${libdir} -llpeg
EOF
