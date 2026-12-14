return {
  name    = "qtpositioning",
  version = "6.8.2-2",
  summary = "Qt 6 positioning (location/geoclue) module",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtpositioning/qtpositioning-6.8.2-2.tar.gz",
  sha256  = "cf12813712ee3d0dfeedc0a68cc287fd8d5f941eeb0af6edaa30464bba132439",
  deps    = { "glibc", "qtbase", "qtdeclarative" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Positioning.so.6")
  end,
}
