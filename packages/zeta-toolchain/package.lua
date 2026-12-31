return {
  name    = "zeta-toolchain",
  version = "1.0.8",
  summary = "Zeta build toolchain (zeta-makepkg, zeta-cli)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zeta-toolchain/zeta-toolchain-1.0.8.tar.gz",
  sha256  = "7c678c81061d81f444d5f2a1dfa6b0f86385420a7a0cff2f166306c2db78ea03",
  deps    = { "lua" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/zeta-makepkg && test -x " .. p.install_root .. "/usr/bin/zeta-cli && test -f " .. p.install_root .. "/usr/lib/zeta-toolchain/packager.lua && test -f " .. p.install_root .. "/usr/lib/zeta-toolchain/closure.lua")
  end,
}
