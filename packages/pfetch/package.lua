return {
  name    = "pfetch",
  version = "3.1.1",
  summary = "Rewrite of the pfetch system information tool",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/pfetch/pfetch-3.1.1.tar.gz",
  sha256  = "5f439bfffb05d38d77e6cf4dcd95ef5cfafac88b9d8e476c0dd26c1e5920a8fe",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/pfetch && " .. p.install_root .. "/usr/bin/pfetch --version | grep -q 'pfetch-rs 3.1.1' && " .. p.install_root .. "/usr/bin/pfetch --help | grep -q -- '-v, --version' && " .. p.install_root .. "/usr/bin/pfetch | grep -qi kernel")
  end,
}
