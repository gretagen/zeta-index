return {
  name    = "zeta-toolchain",
  version = "1.0.7",
  summary = "Zeta build toolchain (zeta-makepkg, zeta-cli)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zeta-toolchain/zeta-toolchain-1.0.7.tar.gz",
  sha256  = "84a292b30cc78e00bf7e43b85089f57ca141616c42814c17ab4ef8d85d403990",
  deps    = { "lua" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/zeta-makepkg && test -x " .. p.install_root .. "/usr/bin/zeta-cli && test -f " .. p.install_root .. "/usr/lib/zeta-toolchain/packager.lua && test -f " .. p.install_root .. "/usr/lib/zeta-toolchain/closure.lua")
  end,
}
