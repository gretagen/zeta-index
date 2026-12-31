return {
  name    = "sysmd-services",
  version = "1.1.0",
  summary = "Haliade system systemd units (sysmd-services)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/sysmd-services/sysmd-services-1.1.0.tar.gz",
  sha256  = "337f55ad5be0349bac1dc88ed536800a45011b256623448bb36f9b265d2fe9fb",
  deps    = {},
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/systemd/system/sshd.service && test -f " .. r .. "/usr/lib/systemd/system/pam_namespace.service && test -d " .. r .. "/usr/lib/systemd/system/NetworkManager.service.d")
    -- connman is package-owned (iniswap must never cat over it): it
    -- carries the restart policy that keeps DNS alive after a crash.
    p:run("grep -q 'Restart=on-failure' " .. r .. "/usr/lib/systemd/system/connman.service")
    -- bluetooth parity with the dinit service
    p:run("test -f " .. r .. "/usr/lib/systemd/system/bluetooth.service && grep -q 'bluetoothd -n' " .. r .. "/usr/lib/systemd/system/bluetooth.service")
    -- Haliade drop-ins: dbus readiness+restart, pulse path, quiet console
    p:run("grep -q 'ExecStartPost' " .. r .. "/usr/lib/systemd/system/dbus.service.d/50-haliade.conf")
    p:run("grep -q 'PULSE_RUNTIME_PATH=%t/pipewire/pulse' " .. r .. "/usr/lib/systemd/system/pipewire-pulse.service.d/50-haliade.conf")
    p:run("grep -q 'ShowStatus=no' " .. r .. "/usr/lib/systemd/system.conf.d/50-haliade.conf")
    -- enablement (relative vendor symlinks, dinit-services boot.d pattern)
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/pipewire.service && test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/bluetooth.service && test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/connman.service")
  end,
}
