return {
  name    = "bluez-qt",
  version = "6.13.0",
  summary = "Qt client library for the BlueZ bluetooth stack",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/bluez-qt/bluez-qt-6.13.0.tar.gz",
  sha256  = "44fb132a080a454eb3a5434480b612e32361eea3aa67d1582c76467c94cdd407",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "bluez" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libKF6BluezQt.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'KF6BluezQtConfig.cmake' | grep -q .")
  end,
}
