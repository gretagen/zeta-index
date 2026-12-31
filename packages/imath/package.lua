return {
  name    = "imath",
  version = "3.2.3",
  summary = "2D/3D vector, matrix and math classes for C++",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/imath/imath-3.2.3.tar.gz",
  sha256  = "515fc816f5080454d67fb30944dd17d84301787ce21927eb21d604982bb3d683",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/Imath/ImathVec.h && test -f " .. p.install_root .. "/usr/lib/cmake/Imath/ImathConfig.cmake")
  end,
}
