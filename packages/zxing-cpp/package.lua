return {
  name    = "zxing-cpp",
  version = "2.3.0",
  summary = "Barcode image reader/writer library (ZXing-C++)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zxing-cpp/zxing-cpp-2.3.0.tar.gz",
  sha256  = "6c9c8e4085bb280638888df995f39da2e97852bc3bf8be5618ce1f27e095ad43",
  deps    = { "glibc", "gcc", "libpng" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libZXing.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'ZXingConfig.cmake' | grep -q .")
  end,
}
