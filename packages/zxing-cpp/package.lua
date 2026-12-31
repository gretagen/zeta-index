return {
  name    = "zxing-cpp",
  version = "2.3.0",
  summary = "Barcode image reader/writer library (ZXing-C++)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zxing-cpp/zxing-cpp-2.3.0.tar.gz",
  sha256  = "7395a6fb3804d89a480b8edc93bfcd43e6be9c0b3722476de578d066df69e4e2",
  deps    = { "glibc", "gcc", "libpng" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libZXing.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'ZXingConfig.cmake' | grep -q .")
  end,
}
