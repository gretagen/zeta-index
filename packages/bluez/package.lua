return {
  name    = "bluez",
  version = "5.87-5",
  summary = "Bluetooth protocol stack (bluetoothd, bluetoothctl, and libraries)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/bluez/bluez-5.87-5.tar.gz",
  sha256  = "1e3038d3574ae9e80da5b6871b5ebb7b15e1a58c80f6f906e39903444c4bcdbd",
  deps    = { "glibc", "glib", "dbus", "readline", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/libexec/bluetooth/bluetoothd && test -x " .. r .. "/usr/bin/bluetoothctl && test -e " .. r .. "/usr/lib/libbluetooth.so.3 && test -f " .. r .. "/usr/lib/pkgconfig/bluez.pc && " .. r .. "/usr/libexec/bluetooth/bluetoothd --version")

    -- openrc: definition present, no runlevel link. supervise-daemon, not
    -- plain command=: bluetoothd -n never daemonizes and start-stop-daemon
    -- would wait forever for it
    p:run("test -x " .. r .. "/etc/init.d/bluetooth")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/bluetooth")
    p:run("grep -q 'bluetoothd' " .. r .. "/etc/init.d/bluetooth")
    p:run("test ! -e " .. r .. "/etc/runlevels/default/bluetooth")

    -- runit: definition outside /etc/service, which runsvdir scans
    p:run("test -x " .. r .. "/usr/lib/runit/services/bluetooth/run")
    p:run("test -x " .. r .. "/usr/lib/runit/services/bluetooth/control")
    p:run("test ! -e " .. r .. "/etc/service/bluetooth/run")

    -- dinit: live-tested host definition verbatim, no boot.d link
    p:run("test -f " .. r .. "/etc/dinit.d/bluetooth")
    p:run("grep -q 'bluetoothd -n' " .. r .. "/etc/dinit.d/bluetooth")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/bluetooth")
    p:run("test ! -e " .. r .. "/etc/dinit.d/boot.d/bluetooth")

    -- shepherd: drop-in outside the scanned directory
    p:run("test -f " .. r .. "/usr/lib/shepherd/services/bluetooth.scm")
    p:run("test ! -e " .. r .. "/etc/shepherd.d/bluetooth.scm")

    -- systemd: unit mirrors the dinit argv, no wants link
    p:run("test -f " .. r .. "/usr/lib/systemd/system/bluetooth.service")
    p:run("grep -q 'bluetoothd -n' " .. r .. "/usr/lib/systemd/system/bluetooth.service")
    p:run("test ! -e " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/bluetooth.service")
  end,
}
