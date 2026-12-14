return {
  name    = "qtwebsockets",
  version = "6.8.2-2",
  summary = "Qt 6 WebSockets module",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtwebsockets/qtwebsockets-6.8.2-2.tar.gz",
  sha256  = "fb2f014d8bc7befb7b5947d90111a92c89ccb8fb8964bff98acc31ce40b0b1a7",
  deps    = { "glibc", "qtbase", "qtdeclarative" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WebSockets.so.6")
  end,
}
