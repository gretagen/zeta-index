return {
  name    = "pcsc-lite",
  version = "2.5.3-2",
  summary = "PC/SC smartcard service and client library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/pcsc-lite/pcsc-lite-2.5.3-2.tar.gz",
  sha256  = "ad46dfdc64bc644e2fa64a88ee61f2bab081bfd6441491b110743225c0688f39",
  deps    = { "glibc", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/sbin/pcscd && test -f " .. p.install_root .. "/usr/lib/libpcsclite.so.1 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libpcsclite.pc && test -f " .. p.install_root .. "/usr/include/PCSC/winscard.h && test -x " .. p.install_root .. "/etc/init.d/pcscd && grep -q -- '-f' " .. p.install_root .. "/etc/init.d/pcscd && test -L " .. p.install_root .. "/etc/runlevels/default/pcscd && test -x " .. p.install_root .. "/etc/service/pcscd/run && test -x " .. p.install_root .. "/etc/service/pcscd/control && test -f " .. p.install_root .. "/etc/dinit.d/pcscd && grep -q 'type = process' " .. p.install_root .. "/etc/dinit.d/pcscd && grep -q '/usr/sbin/pcscd -f' " .. p.install_root .. "/etc/dinit.d/pcscd && test -L " .. p.install_root .. "/etc/dinit.d/boot.d/pcscd && test -f " .. p.install_root .. "/etc/shepherd.d/pcscd.scm && test -f " .. p.install_root .. "/usr/lib/systemd/system/pcscd.service && grep -q 'ExecStart=/usr/sbin/pcscd -f' " .. p.install_root .. "/usr/lib/systemd/system/pcscd.service && test -L " .. p.install_root .. "/usr/lib/systemd/system/multi-user.target.wants/pcscd.service")
  end,
}
