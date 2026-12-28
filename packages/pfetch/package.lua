return {
  name    = "pfetch",
  version = "3.1.1-2",
  summary = "Rewrite of the pfetch system information tool",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/pfetch/pfetch-3.1.1-2.tar.gz",
  sha256  = "a23b7bf033e8061f7aa534daa2ffc91b7c7681d5e03deafa1e69273370994358",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/pfetch && " .. p.install_root .. "/usr/bin/pfetch --version | grep -q 'pfetch-rs 3.1.1' && " .. p.install_root .. "/usr/bin/pfetch --help | grep -q -- '-v, --version' && " .. p.install_root .. "/usr/bin/pfetch | grep -qi kernel && " .. p.install_root .. "/usr/bin/pfetch | grep -q 'pkgs'")
  end,
}
