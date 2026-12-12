return {
  name    = "avahi",
  version = "0.8-4",
  summary = "mDNS/DNS-SD (Bonjour) implementation",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/avahi/avahi-0.8-4.tar.gz",
  sha256  = "3aaf14f0a1fc10af05a6cfdfa66b4ecab8ad4ac5c84d97d60fb32f4468bd2e6e",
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
    -- the hook that creates the avahi account the daemon refuses to run without
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    p:run("grep -q \"target = { \\\"avahi\\\" }\" " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    p:run("grep -q 'useradd -r -M' " .. r .. "/usr/share/zeta/hooks/avahi-user.hook")
    -- and it must be 0600: zeta refuses any hook whose group or world digit
    -- is >= 2, which rules out the usual 0644
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/avahi-user.hook)\" = \"600\"")
    -- openrc: init script plus the enablement rc-update would create
    p:run("test -L " .. r .. "/etc/runlevels/default/avahi")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/avahi/run && test -x " .. r .. "/etc/service/avahi/control")
    -- dinit: depends on the system bus, plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q '^command = /usr/sbin/avahi-daemon --no-drop-root$' " .. r .. "/etc/dinit.d/avahi")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/avahi")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/avahi.scm")
    -- systemd: own unit (the payload ships none) plus the wants symlink
    p:run("test -f " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("grep -q '^ExecStart=/usr/sbin/avahi-daemon --no-drop-root$' " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/avahi.service")
  end,
}
