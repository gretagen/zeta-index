return {
  name    = "ModemManager",
  version = "1.24.2-2",
  summary = "ModemManager daemon and libmm-glib",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/ModemManager/ModemManager-1.24.2-2.tar.gz",
  sha256  = "e20aab88bf5f358edc610606159c85f1b7f0e50ec069573e512aff802446719c",
  deps    = { "glibc", "glib", "libgudev", "gobject-introspection", "libxml2", "polkit", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/sbin/ModemManager && ls " .. p.install_root .. "/usr/lib/libmm-glib.so* | grep -q . && test -f " .. p.install_root .. "/usr/lib/pkgconfig/mm-glib.pc && test -f " .. p.install_root .. "/usr/share/gir-1.0/ModemManager-1.0.gir && test -f " .. p.install_root .. "/usr/share/dbus-1/system-services/org.freedesktop.ModemManager1.service && grep -q 'SystemdService=dbus-org.freedesktop.ModemManager1.service' " .. p.install_root .. "/usr/share/dbus-1/system-services/org.freedesktop.ModemManager1.service && test -x " .. p.install_root .. "/etc/init.d/ModemManager && grep -q 'need dbus' " .. p.install_root .. "/etc/init.d/ModemManager && test -L " .. p.install_root .. "/etc/runlevels/default/ModemManager && test -x " .. p.install_root .. "/etc/service/ModemManager/run && test -x " .. p.install_root .. "/etc/service/ModemManager/control && test -f " .. p.install_root .. "/etc/dinit.d/ModemManager && grep -q 'depends-on: dbus' " .. p.install_root .. "/etc/dinit.d/ModemManager && grep -q '^command = /usr/sbin/ModemManager$' " .. p.install_root .. "/etc/dinit.d/ModemManager && test -L " .. p.install_root .. "/etc/dinit.d/boot.d/ModemManager && test -f " .. p.install_root .. "/etc/shepherd.d/ModemManager.scm && test -f " .. p.install_root .. "/usr/lib/systemd/system/ModemManager.service && grep -q 'ExecStart=/usr/sbin/ModemManager' " .. p.install_root .. "/usr/lib/systemd/system/ModemManager.service && test -L " .. p.install_root .. "/usr/lib/systemd/system/dbus-org.freedesktop.ModemManager1.service && test -L " .. p.install_root .. "/usr/lib/systemd/system/multi-user.target.wants/ModemManager.service")
  end,
}
