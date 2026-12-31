return {
  name    = "avahi",
  version = "0.8-5",
  summary = "mDNS/DNS-SD (Bonjour) implementation",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/avahi/avahi-0.8-5.tar.gz",
  sha256  = "63b29ff4e265809e1894dc1eafb4d884efd1c6f3430834e88bdb8d010733e171",
  deps    = { "glibc", "libdaemon", "dbus", "expat", "glib", "libcap" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("find " .. r .. "/usr/lib -name 'libavahi-common.so*' | grep -q .")
    p:run("test -x " .. r .. "/usr/sbin/avahi-daemon")

    -- every init runs the daemon in the foreground (no -D) with the
    -- privilege drop disabled; -f would be wrong, it means --file
    p:run("test -x " .. r .. "/etc/init.d/avahi")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/avahi")
    p:run("grep -q 'command_args=\"--no-drop-root\"' " .. r .. "/etc/init.d/avahi")
    p:run("test ! -e " .. r .. "/etc/runlevels/default/avahi")

    -- the hook that creates the avahi account the daemon refuses to run without
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    p:run("grep -q \"target = { \\\"avahi\\\" }\" " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    p:run("grep -q 'useradd -r -M' " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/avahi-user.hook)\" = \"600\"")

    -- runit: definition outside the directory runsvdir scans
    p:run("test -x " .. r .. "/usr/lib/runit/services/avahi/run")
    p:run("test -x " .. r .. "/usr/lib/runit/services/avahi/control")
    p:run("test ! -e " .. r .. "/etc/service/avahi/run")

    -- dinit: depends on the system bus, no boot.d link
    p:run("test -f " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q '^command = /usr/sbin/avahi-daemon --no-drop-root$' " .. r .. "/etc/dinit.d/avahi")
    p:run("test ! -e " .. r .. "/etc/dinit.d/boot.d/avahi")

    -- shepherd: drop-in outside /etc/shepherd.d
    p:run("test -f " .. r .. "/usr/lib/shepherd/services/avahi.scm")
    p:run("test ! -e " .. r .. "/etc/shepherd.d/avahi.scm")

    -- systemd: own unit (the payload ships none), no wants link
    p:run("test -f " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("grep -q '^ExecStart=/usr/sbin/avahi-daemon --no-drop-root$' " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("test ! -e " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/avahi.service")
  end,
}
