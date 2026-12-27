return {
  name    = "qtwebsockets",
  version = "6.12.1-1",
  summary = "Qt 6 WebSockets module",
  -- Was a 6.8.2 source build, moved to Arch's qt6-websockets 6.12.1 for
  -- the private ABI reason described in qtsvg. libQt6WebSockets called
  -- into QObjectPrivate, QHttpHeaderParser and QAuthenticatorPrivate,
  -- all private to Qt Network, and 6.12 renamed them. The QML plugin
  -- links libQt6Qml, which Arch does not list but the payload needs.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtwebsockets/qtwebsockets-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "ec52502be6fec22b3b779564e6dcb581e65c64d99761a83da182b602a8bc8661",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WebSockets.so.6"
      .. " && test -e " .. p.install_root .. "/usr/lib/qt6/qml/QtWebSockets/libqmlwebsocketsplugin.so")
  end,
}
