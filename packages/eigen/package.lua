return {
  name    = "eigen",
  version = "3.4.0",
  summary = "C++ linear algebra template library (headers only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/eigen/eigen-3.4.0.tar.gz",
  sha256  = "4e7b33cb72fd42b91ae1e07227abb14a47c26f1ec3bb97029337187fe2768a93",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/eigen3/Eigen/Core && test -f " .. p.install_root .. "/usr/share/eigen3/cmake/Eigen3Config.cmake")
  end,
}
