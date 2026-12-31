return {
  name    = "fzf",
  version = "0.74.4",
  summary = "Command-line fuzzy finder",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fzf/fzf-0.74.4.tar.gz",
  sha256  = "c23d605c7ac99a6e824638d59d0c6d5bfba2bf2f4946b5e85a4cc89291d32796",
  deps    = { "bash", "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/fzf && test -f " .. p.install_root .. "/usr/share/man/man1/fzf.1 && " .. p.install_root .. "/usr/bin/fzf --version | grep -q 0.74.4")
  end,
}
