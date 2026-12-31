return {
  name    = "starship",
  version = "1.28.1",
  summary = "Cross-shell prompt for astronauts (shell prompt)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/starship/starship-1.28.1.tar.gz",
  sha256  = "886a17be179f2c2f3307e1135d1bdce369782f1c816b33029051e2b06f570e8e",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/starship && test -f " .. p.install_root .. "/usr/share/bash-completion/completions/starship && test -f " .. p.install_root .. "/usr/share/zsh/site-functions/_starship && " .. p.install_root .. "/usr/bin/starship --version | grep -q 1.28.1")
  end,
}
