return {
  name    = "doas",
  version = "6.8.2",
  summary = "Execute commands as another user (portable OpenBSD doas)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/doas/doas-6.8.2.tar.gz",
  sha256  = "6313a5e26ec179d7c527bbfbcc209c519e707cc2731aef8f5f3343dbac361051",
  deps    = { "glibc", "pam" },
  archive = { strip = 1 },
  -- doas refuses to run without the setuid bit; the payload ships 755
  -- and commit's cp -a keeps whatever mode staging holds (the dbus
  -- 4750 helper proves setuid survives commit), so the bit is set
  -- here, between extract and commit, the same way dbus does it.
  -- The old manifest put chmod in test, which provide never calls and
  -- -Test refuses outright for remote-url manifests.
  install = function(p)
    p:run("chmod 4755 " .. p.install_root .. "/usr/bin/doas")
  end,
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/doas")
    p:run("grep -q 'pam_unix.so' " .. p.install_root .. "/etc/pam.d/doas")
    p:run("test \"$(stat -c %a " .. p.install_root .. "/usr/bin/doas)\" = \"4755\"")
  end,
}
