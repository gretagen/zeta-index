return {
  name    = "easyanticheat-eos-setup",
  version = "0.1.7",
  summary = "Easy Anti-Cheat EOS service (setup binary + systemd units, standalone)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/easyanticheat-eos-setup/easyanticheat-eos-setup-0.1.7.tar.gz",
  sha256  = "17c03c8a71c737cb58cc2b749b9228b45995a810f9608e6ff161fd537bc309f2",
  deps    = { "glibc", "gcc-libs", "systemd-libs", "systemd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/local/bin/easyanticheat_eos && test -L " .. p.install_root .. "/usr/bin/easyanticheat_eos_setup && test -x " .. p.install_root .. "/usr/bin/easyanticheat_eos_setup && grep -q 'ExecStart=/usr/local/bin/easyanticheat_eos' " .. p.install_root .. "/usr/lib/systemd/system/easyanticheat_eos.service && grep -q 'ListenSequentialPacket=@easyanticheat_eos' " .. p.install_root .. "/usr/lib/systemd/system/easyanticheat_eos.socket && grep -q 'Upholds=easyanticheat_eos.socket' " .. p.install_root .. "/usr/lib/systemd/system/sockets.target.d/easyanticheat_eos.conf && grep -q 'ProductId=standalone' " .. p.install_root .. "/var/lib/easyanticheat_eos/state && " .. p.install_root .. "/usr/local/bin/easyanticheat_eos --version | grep -q '0.1.7' && grep -q 'authorizeuser' " .. p.install_root .. "/usr/share/doc/easyanticheat-eos-setup/README")
  end,
}
