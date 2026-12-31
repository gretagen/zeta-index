return {
  name    = "qtpositioning",
  version = "6.12.1-1",
  summary = "Qt 6 positioning (location/geoclue) module (Arch binary)",
  -- Arch's metadata lists only qt6-base, but libQt6PositioningQuick
  -- NEEDs libQt6Qml/libQt6Quick (verified with readelf), so
  -- qtdeclarative is declared here regardless.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtpositioning/qtpositioning-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "e90a3c252c5494745187c69796a7b92858d8b529f5a6cf3a09faff916f12a053",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Positioning.so.6")
  end,
}
