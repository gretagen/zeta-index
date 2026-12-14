#!/bin/sh
# tilemaker 0.96.0: the git snapshot has no generated configure, so run
# ./autogen.sh (texinfo doc regeneration, then autoreconf -vfi -I m4)
# before the usual configure/make/install.
#
# DESTDIR is exported by zeta-makepkg and honoured by make install, so no
# explicit DESTDIR= here.
#
# --prefix=/usr only: sysconfdir deliberately stays at its default
# ${prefix}/etc, i.e. /usr/etc, which is where zeta keeps config for every
# other package here. Passing --sysconfdir=/etc instead would drop regular
# files at /etc/Tilemaker/*, clobber the hand-made symlinks that already
# live there, and strand the current /usr/etc/Tilemaker/* as untracked
# orphans.
set -e

./autogen.sh
./configure --prefix=/usr
make -j"$(nproc 2>/dev/null || echo 4)"
make install
