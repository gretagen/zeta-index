#!/bin/sh
# xapp 3.4.5: meson with docs on (as Arch), then byte-compile the
# python modules — meson installs them raw, and Arch's package() runs
# compileall with -s "$pkgdir" so the recorded paths carry no stage
# prefix.
set -e

# Same g-ir-scanner workaround as cinnamon-desktop: its shebang points
# at a /usr/sbin/python3 this host lacks, and meson reads the scanner
# path from gobject-introspection-1.0.pc, so both PATH and the pc are
# shadowed inside the build tree.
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

# docs off: gtk-doc (gtkdoc-scan) is not in the index, and these are
# API docs, not anything the library runs with — same call as nemo's
# gtk_doc=false.
meson setup build --prefix=/usr --libdir=/usr/lib \
  --buildtype=release --wrap-mode=nodownload -D docs=false
ninja -C build
DESTDIR="$DESTDIR" ninja -C build install

sp=$(python3 -c "import site; print(site.getsitepackages()[0])")
python3 -m compileall -o 0 -o 1 -o 2 --hardlink-dupes \
  -s "$DESTDIR" "$DESTDIR$sp"
