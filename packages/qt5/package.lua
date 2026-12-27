return {
  name    = "qt5",
  version = "5.15.19",
  summary = "Qt 5 base libraries + headers, cmake configs and moc/rcc/uic (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qt5/qt5-5.15.19.tar.gz",
  sha256  = "5b47d54fa1dad0d6e629b1a3cbdad2caf40dc2214ddda706b3f543e39ec42e89",
  -- libQt5Network links libcrypto.so.4 and libssl.so.4, the same Arch
  -- OpenSSL 4 sonames qtbase needs, so it needs openssl4 as well.
  deps    = { "glibc", "double-conversion", "fontconfig", "freetype", "glib", "gtk3", "harfbuzz", "icu", "libX11", "libXcomposite", "libdrm", "egl", "libinput", "libmtdev", "libpng", "libxcb", "libz", "md4c", "mesa-drivers", "openssl4", "pango", "pcre2", "tslib", "wayland", "xcb-util-image", "xcb-util-keysyms", "xcb-util-renderutil", "xcb-util-wm", "xkbcommon", "zstd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libQt5Core.so.5"
      .. " && test -f " .. p.install_root .. "/usr/lib/cmake/Qt5Core/Qt5CoreConfig.cmake"
      .. " && test -f " .. p.install_root .. "/usr/bin/moc")
  end,
}
