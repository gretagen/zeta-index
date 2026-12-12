return {
  name    = "bluez",
  version = "5.87-4",
  summary = "Bluetooth protocol stack (bluetoothd, bluetoothctl, and libraries)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/bluez/bluez-5.87-4.tar.gz",
  sha256  = "669df30c530e38dd19f0468f93fa84890fa494e1dfbcc51845b0e4ac28ace7d8",
  deps    = { "glibc", "glib", "dbus", "readline", "systemd-libs" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/libexec/bluetooth/bluetoothd && test -x " .. r .. "/usr/bin/bluetoothctl && test -e " .. r .. "/usr/lib/libbluetooth.so.3 && test -f " .. r .. "/usr/lib/pkgconfig/bluez.pc && " .. r .. "/usr/libexec/bluetooth/bluetoothd --version")
    -- openrc: init script plus the enablement rc-update would create.
    -- supervise-daemon, not plain command=: bluetoothd -n never
    -- daemonizes and start-stop-daemon would wait forever for it
    p:run("test -x " .. r .. "/etc/init.d/bluetooth")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/bluetooth")
    p:run("grep -q 'bluetoothd' " .. r .. "/etc/init.d/bluetooth")
    p:run("test -L " .. r .. "/etc/runlevels/default/bluetooth")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/bluetooth/run && test -x " .. r .. "/etc/service/bluetooth/control")
    -- dinit: the live-tested host definition, verbatim, plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/bluetooth")
    p:run("grep -q 'bluetoothd -n' " .. r .. "/etc/dinit.d/bluetooth")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/bluetooth")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/bluetooth")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/bluetooth.scm")
    -- systemd: unit mirroring the dinit argv, plus the wants symlink
    p:run("test -f " .. r .. "/usr/lib/systemd/system/bluetooth.service")
    p:run("grep -q 'bluetoothd -n' " .. r .. "/usr/lib/systemd/system/bluetooth.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/bluetooth.service")
  end,
}
