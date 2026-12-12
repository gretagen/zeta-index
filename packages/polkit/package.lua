return {
  name    = "polkit",
  version = "127-3",
  summary = "Authorization framework for privileged actions",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/polkit/polkit-127-3.tar.gz",
  sha256  = "02dab3c00e40a56fe423f1c2c1b8a8d722d8378036bb0e69e20a73e19c7c4c23",
  deps    = { "glibc", "glib", "expat", "duktape", "gobject-introspection", "pam", "elogind" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/pkexec && test -x " .. r .. "/usr/lib/polkit-1/polkitd")
    -- openrc: init script plus the enablement rc-update would create.
    -- supervise-daemon, not plain command=: polkitd never daemonizes and
    -- start-stop-daemon would wait forever for it
    p:run("test -x " .. r .. "/etc/init.d/polkit")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/polkit")
    p:run("grep -q '^command=/usr/lib/polkit-1/polkitd$' " .. r .. "/etc/init.d/polkit")
    p:run("test -L " .. r .. "/etc/runlevels/default/polkit")
    -- the hook that creates the polkitd account the daemon refuses to run without
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    p:run("grep -q \"target = { \\\"polkit\\\" }\" " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    p:run("grep -q 'useradd -r -M' " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/polkit/run && test -x " .. r .. "/etc/service/polkit/control")
    -- dinit: the live-tested host definition, verbatim, plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/polkit")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/polkit")
    p:run("grep -q 'polkitd' " .. r .. "/etc/dinit.d/polkit")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/polkit")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/polkit.scm")
    -- systemd: upstream unit already in the payload, plus the wants symlink
    p:run("test -f " .. r .. "/usr/lib/systemd/system/polkit.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/polkit.service")
  end,
}
