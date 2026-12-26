return {
  name    = "python-pyqt6-webengine",
  version = "6.140.1-1",
  summary = "Python bindings for Qt WebEngine (Arch binary)",
  -- Version tracks QtWebEngine (6.140.x), not PyQt6 itself. This is
  -- the module qutebrowser imports for its browser widget.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-pyqt6-webengine/python-pyqt6-webengine-6.140.1-1-x86_64.pkg.tar.zst",
  sha256  = "56f5cfd71729c53d3591ca0db40ff466fb4f225408a49a27e681a28d6801afbb",
  deps    = { "glibc", "gcc", "python", "python-pyqt6", "qtbase", "qtwebengine" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/PyQt6/QtWebEngineWidgets.abi3.so")
  end,
}
