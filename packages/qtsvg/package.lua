return {
  name    = "qtsvg",
  version = "6.8.2-2",
  summary = "Qt 6 SVG libraries",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtsvg/qtsvg-6.8.2-2.tar.gz",
  sha256  = "e1523de7fbc65d2eab061b5ffaa6b35b1b49b4433d67f19ffb6bd9857057997f",
  deps    = { "glibc", "libz", "qtbase", "xkbcommon" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Svg.so.6")
  end,
}
