return {
  name    = "zug",
  version = "0.1.2",
  summary = "Transducers for C++ (headers only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zug/zug-0.1.2.tar.gz",
  sha256  = "2dc1392dfc495f3c9f6142ec93fd5dd7496c21277560ddf386a18f0edae57b03",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d " .. p.install_root .. "/usr/include/zug && test -f " .. p.install_root .. "/usr/lib/cmake/Zug/ZugConfig.cmake")
  end,
}
