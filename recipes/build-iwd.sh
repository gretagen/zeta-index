#!/bin/sh
# iwd 3.12: the stock autotools flow plus one host fix. readline.pc
# carries `Requires.private: tinfo` and neither libtinfo nor ncurses
# ships tinfo.pc on this system (ncurses only has the wide tinfow.pc),
# so pkg-config rejects readline and configure dies with "Readline
# library is required". A build-scoped minimal tinfo.pc describes the
# libtinfo.so.6 that IS installed; nothing on the system changes.
#
# systemd units install by default (enable_systemd_service stays on
# unless --disable-systemd-service is passed) — that is what the dbus
# activation file's SystemdService=iwd.service needs, and their absence
# is why iwctl could not reach the daemon.
set -e

# libtinfo/libell edition of the same host quirk: ell's payload also
# lives under /usr/lib64 (libell.so.0 is in ld's cache, but pkg-config
# never looks at /usr/lib64/pkgconfig), so that dir joins the path too.
# ell only has iwd as a consumer, hence build-scoped rather than a
# package rebuild the way libepoxy needed.
mkdir -p .zeta-bin
cat > .zeta-bin/tinfo.pc <<'EOF'
prefix=/usr
exec_prefix=${prefix}
libdir=/usr/lib
includedir=${prefix}/include

Name: tinfo
Description: Terminal control library (terminfo)
Version: 6.6
Libs: -L${libdir} -ltinfo
Cflags: -I${includedir}
EOF
export PKG_CONFIG_PATH="$PWD/.zeta-bin:/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

./configure --prefix=/usr --localstatedir=/var \
  --enable-external-ell --disable-manual-pages
make -j"$(nproc)"
make install DESTDIR="$DESTDIR"
