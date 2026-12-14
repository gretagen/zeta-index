#!/bin/sh
# easyanticheat-eos-setup 0.1.7: lay down the complete EAC service install.
#
# There is no compilation. The payload is Epic's own setup binary (which is
# byte-identical to the installed service executable), the three systemd
# units captured from a working install, and the standalone state marker.
# ZETA has no post-install hooks, so shipping the installed state is what
# makes `zeta -Provide` equivalent to `install standalone`.
#
# The binary lives at /usr/local/bin/easyanticheat_eos because that is the
# path the shipped service unit ExecStart= references, and /usr/bin/
# easyanticheat_eos_setup is a relative symlink to it so the documented
# command names work without duplicating the 3.8 MB binary.
#
# authorizedusers/<uid> is deliberately NOT shipped: it names a specific
# user and would authorize the wrong account on any other machine. The
# README documents the one-time authorizeuser command instead. The state
# file IS shipped because ProductId=standalone is machine-independent and
# is what keeps the service installed when no games remain.
set -e

install -Dm755 easyanticheat_eos \
    "$DESTDIR/usr/local/bin/easyanticheat_eos"
install -d "$DESTDIR/usr/bin"
ln -s ../local/bin/easyanticheat_eos "$DESTDIR/usr/bin/easyanticheat_eos_setup"
install -Dm644 easyanticheat_eos.socket \
    "$DESTDIR/usr/lib/systemd/system/easyanticheat_eos.socket"
install -Dm644 easyanticheat_eos.service \
    "$DESTDIR/usr/lib/systemd/system/easyanticheat_eos.service"
install -Dm644 easyanticheat_eos.conf \
    "$DESTDIR/usr/lib/systemd/system/sockets.target.d/easyanticheat_eos.conf"
install -Dm644 state \
    "$DESTDIR/var/lib/easyanticheat_eos/state"
install -Dm644 README \
    "$DESTDIR/usr/share/doc/easyanticheat-eos-setup/README"
