return {
  name    = "diffutils",
  version = "3.12",
  summary = "Utility programs used for creating patch files",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/diffutils/diffutils-3.12.tar.gz",
  sha256  = "7224c4e61fb78cbba77bbed9036b16cb7a7fc7a7eee4d77e9f175f6a7fac1afd",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/diff && test -x " .. p.install_root .. "/usr/bin/cmp && test -x " .. p.install_root .. "/usr/bin/diff3 && test -x " .. p.install_root .. "/usr/bin/sdiff && " .. p.install_root .. "/usr/bin/diff --version | grep -q 3.12")
  end,
}
