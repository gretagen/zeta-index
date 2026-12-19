return {
  name    = "cli11",
  version = "2.7.2",
  summary = "Header-only C++ command line parser",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/cli11/cli11-2.7.2.tar.gz",
  sha256  = "08ed6867fcf79fd205258330e7fde9899bd29bb977660cf1c310af1582521dd5",
  deps    = {},
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/CLI/CLI.hpp && test -f " .. p.install_root .. "/usr/include/CLI/impl/App_inl.hpp && test -f " .. p.install_root .. "/usr/share/cmake/CLI11/CLI11Config.cmake && test -f " .. p.install_root .. "/usr/share/cmake/CLI11/CLI11Targets.cmake")
  end,
}
