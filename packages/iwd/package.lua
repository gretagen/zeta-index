return {
  name    = "iwd",
  version = "3.12-1",
  summary = "Wireless daemon (iNet Wireless Daemon)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/iwd/iwd-3.12-1.tar.gz",
  sha256  = "f20717281a567dd382076c8c9812f1aa410bc9bb5690f48da46466f5b1482f94",
  deps    = { "glibc", "ell", "readline" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/libexec/iwd && test -x " .. p.install_root .. "/usr/bin/iwctl && test -d " .. p.install_root .. "/etc/iwd && test -f " .. p.install_root .. "/usr/lib/systemd/system/iwd.service && ! strings " .. p.install_root .. "/usr/libexec/iwd | grep -q /usr/var")
  end,
}
