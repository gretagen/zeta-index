return {
  name    = "pcsc-lite",
  version = "2.5.3-3",
  summary = "PC/SC smartcard service and client library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/pcsc-lite/pcsc-lite-2.5.3-3.tar.gz",
  sha256  = "0146ea9f75c68f7bd89ff308b5379cd9381ed0da8e295e1b0e94d4a8badfb81d",
  deps    = { "glibc", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/sbin/pcscd && test -f " .. p.install_root .. "/usr/lib/libpcsclite.so.1 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libpcsclite.pc && test -f " .. p.install_root .. "/usr/include/PCSC/winscard.h && test -x " .. p.install_root .. "/etc/init.d/pcscd && grep -q 'supervisor=supervise-daemon' " .. p.install_root .. "/etc/init.d/pcscd && grep -q -- '-f' " .. p.install_root .. "/etc/init.d/pcscd && test -L " .. p.install_root .. "/etc/runlevels/default/pcscd && test -x " .. p.install_root .. "/etc/service/pcscd/run && test -x " .. p.install_root .. "/etc/service/pcscd/control && test -f " .. p.install_root .. "/etc/dinit.d/pcscd && grep -q 'type = process' " .. p.install_root .. "/etc/dinit.d/pcscd && grep -q '/usr/sbin/pcscd -f' " .. p.install_root .. "/etc/dinit.d/pcscd && test -L " .. p.install_root .. "/etc/dinit.d/boot.d/pcscd && test -f " .. p.install_root .. "/etc/shepherd.d/pcscd.scm && test -f " .. p.install_root .. "/usr/lib/systemd/system/pcscd.service && grep -q 'ExecStart=/usr/sbin/pcscd -f' " .. p.install_root .. "/usr/lib/systemd/system/pcscd.service && test -L " .. p.install_root .. "/usr/lib/systemd/system/multi-user.target.wants/pcscd.service")
  end,
}
