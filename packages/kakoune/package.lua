return {
  name    = "kakoune",
  version = "2026.05.21",
  summary = "Modal code editor focused on efficiency",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kakoune/kakoune-2026.05.21.tar.gz",
  sha256  = "e0e3a33166b8cc77e99ec395dc14ec526857b2a2709524f0badcd616580d4376",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/kak && test -e " .. p.install_root .. "/usr/libexec/kak/kak && test -f " .. p.install_root .. "/usr/share/kak/kakrc && test -d " .. p.install_root .. "/usr/share/kak/rc && test -f " .. p.install_root .. "/usr/share/man/man1/kak.1.gz && test -f " .. p.install_root .. "/usr/share/doc/kak/README.asciidoc && " .. p.install_root .. "/usr/bin/kak -version | grep -q '2026.05.21'")
  end,
}
