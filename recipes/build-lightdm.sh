#!/bin/sh
# build-lightdm.sh -- lightdm from source with the distro glue.
#
# Three jobs the upstream tarball alone cannot do:
#   1. fetch the glue Arch's packaging carries (PAM, Xsession, polkit,
#      sysusers/tmpfiles, config patch), because a recipe has one url;
#   2. patch doc/help out: gtk-doc and yelp-tools are absent from this
#      index and their m4 macros are not vendored, so aclocal would stop
#      autoconf cold. Man pages still ship from data/;
#   3. ship zeta's user-creation hook instead of relying on Arch's
#      sysusers pacman hook, which zeta never runs.
set -e

GLUE_BASE="https://gitlab.archlinux.org/archlinux/packaging/packages/lightdm/-/raw/main"
GLUE=".zeta-glue"
mkdir -p "$GLUE"
for f in lightdm.pam lightdm-autologin.pam Xsession lightdm.rules \
         lightdm.sysusers lightdm.tmpfiles lightdm-default-config.patch; do
  curl -fsSL "$GLUE_BASE/$f" -o "$GLUE/$f"
done

# Arch's config defaults: /run/lightdm, session-wrapper pointing at the
# real Xsession, uid floor 1000, nologin paths this distro uses.
patch -Np1 -i "$GLUE/lightdm-default-config.patch"

# Drop the doc/help toolchain (see header).
sed -i '/^GTK_DOC_CHECK$/d;/^YELP_HELP_INIT$/d' configure.ac
sed -i '/^doc\/Makefile$/d;/^help\/Makefile$/d' configure.ac
sed -i 's/^SUBDIRS += data po src doc help$/SUBDIRS += data po src/' Makefile.am
sed -i '/^gtkdocize/d;/^YELP=/,/^fi$/d' autogen.sh

NOCONFIGURE=1 ./autogen.sh

# g-ir-scanner ships a #!/usr/bin/env /usr/sbin/python3 shebang and this
# host has no /usr/sbin/python3 (same quirk that forced libmypaint's
# --disable-introspection). Copy the scanner with a working shebang and
# shadow the .pc: introspection.m4 resets any env override of
# INTROSPECTION_SCANNER and re-reads g_ir_scanner from pkg-config. The
# copy still finds giscanner via the script's hard-coded /usr/lib
# fallback once its relative paths miss.
mkdir -p .zeta-bin .zeta-pc
sed '1s|.*|#!/usr/bin/python3|' /usr/bin/g-ir-scanner > .zeta-bin/g-ir-scanner
chmod +x .zeta-bin/g-ir-scanner
PCDIR="$(pkg-config --variable=pcfiledir gobject-introspection-1.0)"
sed "s|^g_ir_scanner=.*|g_ir_scanner=$PWD/.zeta-bin/g-ir-scanner|" \
  "$PCDIR/gobject-introspection-1.0.pc" > .zeta-pc/gobject-introspection-1.0.pc

PKG_CONFIG_PATH="$PWD/.zeta-pc${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}" \
./configure --prefix=/usr \
  --libexecdir=/usr/lib/lightdm \
  --localstatedir=/var \
  --sbindir=/usr/bin \
  --sysconfdir=/etc \
  --disable-static \
  --disable-tests \
  --disable-liblightdm-qt5 \
  --disable-liblightdm-qt6 \
  --with-greeter-user=lightdm \
  --with-greeter-session=lightdm-gtk-greeter

make -j"$(nproc)"
env DESTDIR="$DESTDIR" make install

# upstart unit is dead weight on a dinit host; Arch removes it too
rm -rf "$DESTDIR/etc/init"

# Glue: Arch's PAM stack (this distro's system-login family) overwrites
# upstream's bare one. system-local-login does not exist here, so the
# autologin include is remapped to system-login.
mkdir -p "$DESTDIR/etc/pam.d" "$DESTDIR/etc/lightdm"
install -Dm644 "$GLUE/lightdm.pam" "$DESTDIR/etc/pam.d/lightdm"
sed 's/system-local-login/system-login/' "$GLUE/lightdm-autologin.pam" \
  > "$DESTDIR/etc/pam.d/lightdm-autologin"
install -Dm755 "$GLUE/Xsession" "$DESTDIR/etc/lightdm/Xsession"
install -Dm644 "$GLUE/lightdm.rules" "$DESTDIR/usr/share/polkit-1/rules.d/lightdm.rules"
install -Dm644 "$GLUE/lightdm.sysusers" "$DESTDIR/usr/lib/sysusers.d/lightdm.conf"
install -Dm644 "$GLUE/lightdm.tmpfiles" "$DESTDIR/usr/lib/tmpfiles.d/lightdm.conf"

# zeta runs no maintainer scripts, so the greeter's account comes from a
# post-transaction hook (avahi-user.hook pattern).
mkdir -p "$DESTDIR/usr/share/zeta/hooks"
cat > "$DESTDIR/usr/share/zeta/hooks/lightdm-user.hook" <<'EOF'
return {
  order = 50,
  trigger = { op = "install", type = "package", target = { "lightdm" } },
  action = {
    when = "post",
    exec = "getent group lightdm >/dev/null || groupadd -r lightdm; getent passwd lightdm >/dev/null || useradd -r -M -g lightdm -d /var/lib/lightdm -s /sbin/nologin lightdm; systemd-tmpfiles --create /usr/lib/tmpfiles.d/lightdm.conf",
    description = "create the lightdm account and its runtime directories",
  },
}
EOF
chmod 600 "$DESTDIR/usr/share/zeta/hooks/lightdm-user.hook"
