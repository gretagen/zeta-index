return {
  name    = "prison",
  version = "6.14.0",
  summary = "Barcode api, Qt library to produce and scan codes",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/prison/prison-6.14.0.tar.gz",
  sha256  = "acf5de610c6ddbfd7698192c33bb3ff9a24a8d54303b1d6bfafb3c0a4da2af85",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "qtmultimedia", "libqrencode", "zxing-cpp" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libKF6Prison.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libKF6PrisonScanner.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'KF6PrisonConfig.cmake' | grep -q .")
  end,
}
