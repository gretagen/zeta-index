return {
  name    = "polkit",
  version = "127-5",
  summary = "Authorization framework for privileged actions",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/polkit/polkit-127-5.tar.gz",
  sha256  = "221580d87e549cb33be8a9f93a8a20ee60394f4d9b2de230ca372239f933a1f8",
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
    -- and it must be 0600: zeta refuses any hook whose group or world digit
    -- is >= 2, which rules out the usual 0644
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/polkit-user.hook)\" = \"600\"")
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
    -- the dbus activation entry must be GONE: when it is present, a client
    -- asking for org.freedesktop.PolicyKit1 before our service owns it
    -- makes dbus activate polkitd itself, that instance grabs the name,
    -- and the unit's own polkitd then exits with "Lost the name" and
    -- restart-loops into start-limit-hit. The bus policy file in
    -- system.d is unrelated and stays.
    p:run("test ! -e " .. r .. "/usr/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service")
    p:run("test -f " .. r .. "/usr/share/dbus-1/system.d/org.freedesktop.PolicyKit1.conf")
  end,
}
