return {
  name    = "sbsigntools",
  version = "0.9.5",
  summary = "Tools to manipulate signatures on UEFI binaries and drivers",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/sbsigntools/sbsigntools-0.9.5.tar.gz",
  sha256  = "871df112b0af9ec4867528a19ea9a005b95ecff494bf7fb4911ff987374dd609",
  deps    = { "glibc", "openssl", "util-linux" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/sbsign && test -x " .. p.install_root .. "/usr/bin/sbverify && test -x " .. p.install_root .. "/usr/bin/sbattach && test -x " .. p.install_root .. "/usr/bin/sbvarsign && test -x " .. p.install_root .. "/usr/bin/sbsiglist && test -x " .. p.install_root .. "/usr/bin/sbkeysync && test -f " .. p.install_root .. "/usr/share/man/man1/sbsign.1 && test -f " .. p.install_root .. "/usr/share/man/man1/sbverify.1 && test -f " .. p.install_root .. "/usr/share/man/man1/sbattach.1 && test -f " .. p.install_root .. "/usr/share/man/man1/sbvarsign.1 && test -f " .. p.install_root .. "/usr/share/man/man1/sbsiglist.1 && test -f " .. p.install_root .. "/usr/share/man/man1/sbkeysync.1 && " .. p.install_root .. "/usr/bin/sbsign 2>&1 | grep -qi usage")
  end,
}
