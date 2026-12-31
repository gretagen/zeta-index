return {
  name    = "tinyxml2",
  version = "11.0.0",
  summary = "Simple, small, efficient C++ XML parser",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/tinyxml2/tinyxml2-11.0.0.tar.gz",
  sha256  = "6a3ca1ed9d06c5f0f1a92dde26e0a498e9ead65f22ff3f7c14f9215c44e79937",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/tinyxml2.h && test -f " .. p.install_root .. "/usr/lib/libtinyxml2.so && test -f " .. p.install_root .. "/usr/lib/pkgconfig/tinyxml2.pc")
  end,
}
