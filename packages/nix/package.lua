return {
  name    = "nix",
  version = "2.35.2-7",
  summary = "Nix package manager (official prebuilt binary, /nix store layout)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/nix/nix-2.35.2-7.tar.xz",
  sha256  = "51939693200f8049ed288825e97b67938a8a8a65add8d181677041cbecda3525",
  deps    = { "gcc", "glibc", "libgcc", "libstdc++" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -L " .. r .. "/usr/bin/nix && test -x " .. r .. "/nix/store/irfrbndi76zhkvqsfhmsn4a99iafck29-nix-2.35.2/bin/nix-store && test -s " .. r .. "/nix/var/nix/db/db.sqlite")
    p:run("test -f " .. r .. "/etc/nix/nix.conf && test -f " .. r .. "/etc/profile.d/nix-haliade.sh")

    -- openrc: definition present, no runlevel link. supervise-daemon, not
    -- plain command=: nix never forks, and the Nix manual says so, so
    -- start-stop-daemon would wait forever
    p:run("test -x " .. r .. "/etc/init.d/nix-daemon")
    p:run("grep -q 'supervisor=supervise-daemon' " .. r .. "/etc/init.d/nix-daemon")
    p:run("grep -q '^command=/usr/bin/nix-daemon$' " .. r .. "/etc/init.d/nix-daemon")
    p:run("test ! -e " .. r .. "/etc/runlevels/default/nix-daemon")

    -- runit: definition outside the directory runsvdir scans
    p:run("test -x " .. r .. "/usr/lib/runit/services/nix-daemon/run")
    p:run("test -x " .. r .. "/usr/lib/runit/services/nix-daemon/control")
    p:run("grep -q '^exec /usr/bin/nix-daemon$' " .. r .. "/usr/lib/runit/services/nix-daemon/run")
    p:run("test ! -e " .. r .. "/etc/service/nix-daemon/run")

    -- dinit: definition plus no boot.d link
    p:run("test -f " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("grep -q 'type = process' " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("grep -q '^command = /usr/bin/nix-daemon$' " .. r .. "/etc/dinit.d/nix-daemon")
    p:run("test ! -e " .. r .. "/etc/dinit.d/boot.d/nix-daemon")

    -- shepherd: drop-in outside the scanned directory
    p:run("test -f " .. r .. "/usr/lib/shepherd/services/nix-daemon.scm")
    p:run("test ! -e " .. r .. "/etc/shepherd.d/nix-daemon.scm")

    -- systemd: own unit plus no wants link. The store copy under
    -- /nix/store is deliberately left alone, it is closure content
    p:run("test -f " .. r .. "/usr/lib/systemd/system/nix-daemon.service")
    p:run("grep -q '^ExecStart=/usr/bin/nix-daemon$' " .. r .. "/usr/lib/systemd/system/nix-daemon.service")
    p:run("test ! -e " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/nix-daemon.service")

    -- the hook must still be here, must be 0600 (zeta rejects anything
    -- with a group or world digit of 2 or more), and must no longer tell
    -- the user to wire nix-daemon up by hand
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook")
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook)\" = \"600\"")
    p:run("grep -q 'nix-declarative-helper' " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook")
    p:run("test \"$(grep -c 'manually' " .. r .. "/usr/share/zeta/hooks/nix-install-note.hook)\" = \"0\"")
  end,
}
