return {
  name    = "qtwayland",
  version = "6.8.2-2",
  summary = "Qt 6 Wayland client libraries",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtwayland/qtwayland-6.8.2-2.tar.gz",
  sha256  = "9a0a7af62206d76172e7249526f0a6b8f64228be97c0be46922e9191b5495e08",
  deps    = { "glibc", "qtbase", "qtsvg", "qtdeclarative", "wayland", "xkbcommon" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WaylandClient.so.6")
  end,
}
