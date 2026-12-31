return {
  name    = "seatd",
  version = "0.9.3-5",
  summary = "Seat management daemon and library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/seatd/seatd-0.9.3-5.tar.gz",
  sha256  = "3e6a2157553ce31b4034a346b2b6aab1136ae40709332ffd90c502fc96304eab",
  deps    = { "glibc", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libseat.so.1 && test -f " .. p.install_root .. "/usr/include/libseat.h && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libseat.pc && test -x " .. p.install_root .. "/usr/bin/seatd && test -x " .. p.install_root .. "/usr/bin/seatd-launch && PKG_CONFIG_PATH=" .. p.install_root .. "/usr/lib/pkgconfig pkg-config --exists libseat && test -x " .. p.install_root .. "/etc/init.d/seatd && grep -q 'supervisor=supervise-daemon' " .. p.install_root .. "/etc/init.d/seatd && grep -q -- '-g video' " .. p.install_root .. "/etc/init.d/seatd && test ! -e " .. p.install_root .. "/etc/runlevels/default/seatd && test -x " .. p.install_root .. "/usr/lib/runit/services/seatd/run && test -x " .. p.install_root .. "/usr/lib/runit/services/seatd/control && test ! -e " .. p.install_root .. "/etc/service/seatd/run && test -f " .. p.install_root .. "/etc/dinit.d/seatd && grep -q 'type = process' " .. p.install_root .. "/etc/dinit.d/seatd && grep -q -- '-g video' " .. p.install_root .. "/etc/dinit.d/seatd && test ! -e " .. p.install_root .. "/etc/dinit.d/boot.d/seatd && test -f " .. p.install_root .. "/usr/lib/shepherd/services/seatd.scm && test ! -e " .. p.install_root .. "/etc/shepherd.d/seatd.scm && test -f " .. p.install_root .. "/usr/lib/systemd/system/seatd.service && grep -q 'ExecStart=/usr/bin/seatd -g video' " .. p.install_root .. "/usr/lib/systemd/system/seatd.service && test ! -e " .. p.install_root .. "/usr/lib/systemd/system/multi-user.target.wants/seatd.service")
  end,
}
