return {
  name    = "wallust",
  version = "3.5.2",
  summary = "Generate a 16 color scheme based on an image (pywal in Rust)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wallust/wallust-3.5.2.tar.gz",
  sha256  = "98145e366569654718fe7c7611590f928da6653913fdf3c4ea48b67ea86150fc",
  deps    = { "glibc", "gcc", "libz" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wallust && " .. p.install_root .. "/usr/bin/wallust --version >/dev/null && " .. p.install_root .. "/usr/bin/wallust --version | grep -q '3.5.2' && test -f " .. p.install_root .. "/usr/share/man/man1/wallust.1 && test -f " .. p.install_root .. "/usr/share/man/man5/wallust.5 && test -f " .. p.install_root .. "/usr/share/man/man1/wallust-cs.1 && test -f " .. p.install_root .. "/usr/share/man/man1/wallust-run.1 && test -f " .. p.install_root .. "/usr/share/man/man1/wallust-theme.1 && test -f " .. p.install_root .. "/usr/share/zsh/site-functions/_wallust && test -f " .. p.install_root .. "/usr/share/fish/vendor_completions.d/wallust.fish && test -f " .. p.install_root .. "/usr/share/bash-completion/completions/wallust.bash")
  end,
}
