return {
  name    = "qttools",
  version = "6.8.2-2",
  summary = "Qt 6 tools (linguist, qdbus, qtpaths)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qttools/qttools-6.8.2-2.tar.gz",
  sha256  = "e461a5f6b982ce5d740c46591d441c43b91c0d477e86f0208caca7cce12e3d23",
  deps    = { "glibc", "qtbase", "qtdeclarative" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/lrelease && test -x " .. p.install_root .. "/usr/bin/lupdate && test -x " .. p.install_root .. "/usr/bin/qdbus && test -x " .. p.install_root .. "/usr/bin/qtdiag6")
  end,
}
