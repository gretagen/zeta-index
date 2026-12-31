#!/bin/sh
# nemo 6.8.7: apply Arch's CSD position patch (lives next to the
# recipe), then meson with Arch's flags minus gtk_doc — gtk-doc is not
# in the index and the API docs are not needed to run the file manager.
set -e

patch -p1 < "$(dirname "$0")/nemo-csd.patch"

# Same g-ir-scanner workaround as cinnamon-desktop/xapp: broken
# /usr/sbin/python3 shebang, and meson reads the scanner path from the
# gobject-introspection pc — both are shadowed inside the build tree.
mkdir -p .zeta-bin
cat > .zeta-bin/g-ir-scanner <<'WRAP'
#!/bin/sh
exec /usr/bin/python3 /usr/bin/g-ir-scanner "$@"
WRAP
chmod +x .zeta-bin/g-ir-scanner
sed "s|^g_ir_scanner=.*|g_ir_scanner=$PWD/.zeta-bin/g-ir-scanner|" \
  /usr/lib/pkgconfig/gobject-introspection-1.0.pc \
  > .zeta-bin/gobject-introspection-1.0.pc
export PATH="$PWD/.zeta-bin:$PATH"
export PKG_CONFIG_PATH="$PWD/.zeta-bin${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

meson setup build --prefix=/usr --libdir=/usr/lib \
  --libexecdir=lib/nemo \
  --buildtype=release --wrap-mode=nodownload \
  -D gtk_doc=false \
  -D gtk_layer_shell=true
ninja -C build
DESTDIR="$DESTDIR" ninja -C build install
