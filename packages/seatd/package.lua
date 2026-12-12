return {
  name    = "seatd",
  version = "0.9.3-3",
  summary = "Seat management daemon and library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/seatd/seatd-0.9.3-3.tar.gz",
  sha256  = "c5ac5a8a1b13a53f9b8ea08d0d831433a5c21962935ecfce126bb79067f0b558",
  deps    = { "glibc", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libseat.so.1 && test -f " .. p.install_root .. "/usr/include/libseat.h && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libseat.pc && test -x " .. p.install_root .. "/usr/bin/seatd && test -x " .. p.install_root .. "/usr/bin/seatd-launch && PKG_CONFIG_PATH=" .. p.install_root .. "/usr/lib/pkgconfig pkg-config --exists libseat && test -x " .. p.install_root .. "/etc/init.d/seatd && grep -q -- '-g video' " .. p.install_root .. "/etc/init.d/seatd && test -L " .. p.install_root .. "/etc/runlevels/default/seatd && test -x " .. p.install_root .. "/etc/service/seatd/run && test -x " .. p.install_root .. "/etc/service/seatd/control && test -f " .. p.install_root .. "/etc/dinit.d/seatd && grep -q 'type = process' " .. p.install_root .. "/etc/dinit.d/seatd && grep -q -- '-g video' " .. p.install_root .. "/etc/dinit.d/seatd && test -L " .. p.install_root .. "/etc/dinit.d/boot.d/seatd && test -f " .. p.install_root .. "/etc/shepherd.d/seatd.scm && test -f " .. p.install_root .. "/usr/lib/systemd/system/seatd.service && grep -q 'ExecStart=/usr/bin/seatd -g video' " .. p.install_root .. "/usr/lib/systemd/system/seatd.service && test -L " .. p.install_root .. "/usr/lib/systemd/system/multi-user.target.wants/seatd.service")
  end,
}
