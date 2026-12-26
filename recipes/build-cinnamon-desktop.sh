#!/bin/sh
# cinnamon-desktop 6.8.4: -Dc_args points sd-login.h at elogind (the
# installed systemd construct ships no headers on this system), and
# g-ir-scanner gets a PATH-shadowed wrapper: its
# #!/usr/bin/env /usr/sbin/python3 shebang does not exist here, so the
# wrapper invokes the scanner as a plain python3 script instead. The
# wrapper lives in the build tree only — nothing on the system changes.
# This is the same scanner trap libmypaint hit (there solved by turning
# introspection off; here the typelib is wanted, so the scanner is
# worked around instead).
set -e

mkdir -p .zeta-bin
cat > .zeta-bin/g-ir-scanner <<'WRAP'
#!/bin/sh
exec /usr/bin/python3 /usr/bin/g-ir-scanner "$@"
WRAP
chmod +x .zeta-bin/g-ir-scanner
# PATH alone does not shadow the scanner: meson's gnome module reads the
# absolute path from gobject-introspection-1.0.pc's g_ir_scanner
# variable, so a patched .pc has to sit in front of the system one.
sed "s|^g_ir_scanner=.*|g_ir_scanner=$PWD/.zeta-bin/g-ir-scanner|" \
  /usr/lib/pkgconfig/gobject-introspection-1.0.pc \
  > .zeta-bin/gobject-introspection-1.0.pc
export PATH="$PWD/.zeta-bin:$PATH"
export PKG_CONFIG_PATH="$PWD/.zeta-bin${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

meson setup build --prefix=/usr --libdir=/usr/lib \
  --buildtype=release --wrap-mode=nodownload \
  -Dc_args=-I/usr/include/elogind
ninja -C build
DESTDIR="$DESTDIR" ninja -C build install
