return {
  name    = "qtsensors",
  version = "6.8.2-2",
  summary = "Qt 6 sensors (accelerometer/gyroscope...) module",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtsensors/qtsensors-6.8.2-2.tar.gz",
  sha256  = "b97ee3a585176ce6af6f30048ab563cf65e0793e850ae76ce21f5e30a6fd68d4",
  deps    = { "glibc", "qtbase", "qtdeclarative" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Sensors.so.6")
  end,
}
