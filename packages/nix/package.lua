return {
  name    = "nix",
  version = "2.35.2-6",
  summary = "Nix package manager (official prebuilt binary, /nix store layout)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/nix/nix-2.35.2-6.tar.xz",
  sha256  = "1c81faedc9dbdb71b645fd6311c8b049f0ac2f3463d01a6b00f0426581390111",
  deps    = { "gcc", "glibc", "libgcc", "libstdc++" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -L " .. r .. "/usr/bin/nix && test -x " .. r .. "/nix/store/irfrbndi76zhkvqsfhmsn4a99iafck29-nix-2.35.2/bin/nix-store && test -s " .. r .. "/nix/var/nix/db/db.sqlite")
    p:run("test -f " .. r .. "/etc/nix/nix.conf && test -f " .. r .. "/etc/profile.d/nix-haliade.sh")
    -- openrc: init script plus the enablement rc-update would create.
    -- supervise-daemon, not plain command=: nix never forks, and the
    -- Nix manual says so, so start-stop-daemon would wait forever
    p:run("test -x " .. r .. "/etc/init.d/nix-daemon")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/nix-daemon")
    p:run("grep -q '^command=/usr/bin/nix-daemon$' " .. r .. "/etc/init.d/nix-daemon")
    p:run("test -L " .. r .. "/etc/runlevels/default/nix-daemon")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/nix-daemon/run && test -x " .. r .. "/etc/service/nix-daemon/control")
    p:run("grep -q '^exec /usr/bin/nix-daemon$' " .. r .. "/etc/service/nix-daemon/run")
    -- dinit: definition plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("grep -q 'type = process' " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("grep -q '^command = /usr/bin/nix-daemon$' " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/nix-daemon")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/nix-daemon.scm")
    -- systemd: own unit plus the wants symlink. The store copy under
    -- /nix/store is deliberately left alone, it is closure content
    p:run("test -f " .. r .. "/usr/lib/systemd/system/nix-daemon.service")
    p:run("grep -q '^ExecStart=/usr/bin/nix-daemon$' " .. r .. "/usr/lib/systemd/system/nix-daemon.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/nix-daemon.service")
    -- the hook must still be here, must be 0600 (zeta rejects anything
    -- with a group or world digit of 2 or more), and must no longer tell
    -- the user to wire nix-daemon up by hand
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook")
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook)\" = \"600\"")
    p:run("grep -q 'nix-declarative-helper' " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook")
    p:run("test \"$(grep -c 'manually' " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook)\" = \"0\"")
  end,
}
