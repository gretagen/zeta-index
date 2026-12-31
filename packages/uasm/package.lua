return {
  name    = "uasm",
  version = "2.63",
  summary = "MASM-compatible assembler (build tool for 7zip asm)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/uasm/uasm-2.63.tar.gz",
  sha256  = "8ffb697333e2d3af3a3ebf77e84b20b1fcee967212347debfb7f92e86af1bf09",
  deps    = { "glibc", "bash", "sed" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/uasm && test -x " .. p.install_root .. "/usr/bin/uasm-nocolor && strings " .. p.install_root .. "/usr/bin/uasm | grep -q 'Masm-compatible' && strings " .. p.install_root .. "/usr/bin/uasm | grep -q 'Dec 19 2026'")
  end,
}
