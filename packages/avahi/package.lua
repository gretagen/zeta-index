return {
  name    = "avahi",
  version = "0.8-2",
  summary = "mDNS/DNS-SD (Bonjour) implementation",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/avahi/avahi-0.8-2.tar.gz",
  sha256  = "e848240c4975d9f5432a551ddc94d2ea1a3d5b29eec08bd232d7b0a11d0522b2",
  deps    = { "glibc", "libdaemon", "dbus", "expat", "glib", "libcap" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("find " .. r .. "/usr/lib -name 'libavahi-common.so*' | grep -q .")
    p:run("test -x " .. r .. "/usr/sbin/avahi-daemon")
    -- every init runs the daemon in the foreground and skips the privilege
    -- drop, since Haliade has no avahi system user
    p:run("grep -q -- '--no-drop-root' " .. r .. "/etc/init.d/avahi")
    p:run("grep -q -- '--no-drop-root -f' " .. r .. "/etc/init.d/avahi")
    -- openrc: init script plus the enablement rc-update would create
    p:run("test -x " .. r .. "/etc/init.d/avahi")
    p:run("test -L " .. r .. "/etc/runlevels/default/avahi")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/avahi/run && test -x " .. r .. "/etc/service/avahi/control")
    -- dinit: depends on the system bus, plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q 'depends-on: dbus' " .. r .. "/etc/dinit.d/avahi")
    p:run("grep -q -- '--no-drop-root -f' " .. r .. "/etc/dinit.d/avahi")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/avahi")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/avahi.scm")
    -- systemd: own unit (the payload ships none) plus the wants symlink
    p:run("test -f " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("grep -q -- '--no-drop-root -f' " .. r .. "/usr/lib/systemd/system/avahi.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/avahi.service")
  end,
}
