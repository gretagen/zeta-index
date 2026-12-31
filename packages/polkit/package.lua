return {
  name    = "polkit",
  version = "127-6",
  summary = "Authorization framework for privileged actions",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/polkit/polkit-127-6.tar.gz",
  sha256  = "4358cdfefbaeece1d75d1739959831eff66660a516a77c271d5c709149ab97cf",
  deps    = { "glibc", "glib", "expat", "duktape", "gobject-introspection", "pam", "elogind" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/pkexec && test -x " .. r .. "/usr/lib/polkit-1/polkitd")

    -- openrc: definition present, enablement ABSENT. The nacelle
    -- rc-services generator creates the runlevel link only when the
    -- service is declared, which is the whole point of this version.
    p:run("test -x " .. r .. "/etc/init.d/polkit")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/polkit")
    p:run("grep -q '^command=/usr/lib/polkit-1/polkitd$' " .. r .. "/etc/init.d/polkit")
    p:run("test ! -e " .. r .. "/etc/runlevels/default/polkit")

    -- the hook that creates the polkitd account the daemon refuses to run without,
    -- at 0600 because zeta rejects any hook whose group or world digit is 2 or more
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    p:run("grep -q \"target = { \\\"polkit\\\" }\" " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    p:run("grep -q 'useradd -r -M' " .. r .. "/usr/share/zeta/hooks/polkit-user.hook")
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/polkit-user.hook)\" = \"600\"")

    -- runit: definition OUTSIDE the scanned directory, since
    -- runsvdir -P /etc/service makes presence itself the enablement
    p:run("test -x " .. r .. "/usr/lib/runit/services/polkit/run")
    p:run("test -x " .. r .. "/usr/lib/runit/services/polkit/control")
    p:run("test ! -e " .. r .. "/etc/service/polkit/run")

    -- dinit: live-tested host definition verbatim, no boot.d link
    p:run("test -f " .. r .. "/etc/dinit.d/polkit")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/polkit")
    p:run("grep -q 'polkitd' " .. r .. "/etc/dinit.d/polkit")
    p:run("test ! -e " .. r .. "/etc/dinit.d/boot.d/polkit")

    -- shepherd: drop-in outside /etc/shepherd.d, which /etc/shepherd.scm scans
    p:run("test -f " .. r .. "/usr/lib/shepherd/services/polkit.scm")
    p:run("test ! -e " .. r .. "/etc/shepherd.d/polkit.scm")

    -- systemd: upstream unit stays, the wants link goes
    p:run("test -f " .. r .. "/usr/lib/systemd/system/polkit.service")
    p:run("test ! -e " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/polkit.service")

    -- the dbus activation entry must stay GONE: when present, a client
    -- asking for org.freedesktop.PolicyKit1 before our service owns it
    -- makes dbus activate polkitd itself, that instance grabs the name,
    -- and the unit own polkitd exits with "Lost the name" and
    -- restart-loops into start-limit-hit. The bus policy in system.d is
    -- unrelated and stays.
    p:run("test ! -e " .. r .. "/usr/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service")
    p:run("test -f " .. r .. "/usr/share/dbus-1/system.d/org.freedesktop.PolicyKit1.conf")
  end,
}
