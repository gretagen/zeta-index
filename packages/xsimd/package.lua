return {
  name    = "xsimd",
  version = "14.3.0",
  summary = "C++ wrappers for SIMD intrinsics (headers only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xsimd/xsimd-14.3.0.tar.gz",
  sha256  = "5566db7fa7b900e1a0253b9a73946c68b10ba459e8d1e823d6fdee416bd626a3",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/xsimd/xsimd.hpp && test -f " .. p.install_root .. "/usr/share/cmake/xsimd/xsimdConfig.cmake")
  end,
}
