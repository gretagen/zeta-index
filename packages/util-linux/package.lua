return {
  name    = "util-linux",
  version = "2.42-4",
  summary = "Essential Linux system utilities (mount, losetup, fdisk, blkid, agetty, lsblk, etc.)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/util-linux/util-linux-2.42-4.tar.gz",
  sha256  = "dddbe0a65c580dd9ac552090c6bb50e29e44cff04d5df4ccacff31324665a01b",
  deps    = { "glibc", "systemd-libs", "pam", "libz", "file", "libcap-ng", "libxcrypt", "ncurses", "readline" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/mount -a -x " .. r .. "/usr/sbin/agetty -a -x " .. r .. "/usr/bin/lsblk")
    -- rfkill ships with the binary it drives
    p:run("test -x " .. r .. "/usr/sbin/rfkill")

    -- openrc: custom start() that backgrounds the loop, no runlevel link.
    -- The loop must stay backgrounded: OpenRC runs a runlevel sequentially
    -- and the loop takes its full 30s on a machine with no radios
    p:run("test -x " .. r .. "/etc/init.d/rfkill")
    p:run("grep -q '2>&1 &' " .. r .. "/etc/init.d/rfkill")
    p:run("test ! -e " .. r .. "/etc/runlevels/default/rfkill")

    -- runit: definition outside the scanned directory
    p:run("test -x " .. r .. "/usr/lib/runit/services/rfkill/run")
    p:run("test -x " .. r .. "/usr/lib/runit/services/rfkill/control")
    p:run("test ! -e " .. r .. "/etc/service/rfkill/run")

    -- dinit: live-tested host definition verbatim, no boot.d link
    p:run("test -f " .. r .. "/etc/dinit.d/rfkill")
    p:run("grep -q 'waits-for: iwd' " .. r .. "/etc/dinit.d/rfkill")
    p:run("grep -q 'restart = false' " .. r .. "/etc/dinit.d/rfkill")
    p:run("test ! -e " .. r .. "/etc/dinit.d/boot.d/rfkill")

    -- shepherd: drop-in outside the scanned directory
    p:run("test -f " .. r .. "/usr/lib/shepherd/services/rfkill.scm")
    p:run("test ! -e " .. r .. "/etc/shepherd.d/rfkill.scm")

    -- systemd: oneshot-style loop that never holds the boot open, no wants link
    p:run("test -f " .. r .. "/usr/lib/systemd/system/rfkill.service")
    p:run("grep -q 'Type=simple' " .. r .. "/usr/lib/systemd/system/rfkill.service")
    p:run("test ! -e " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/rfkill.service")
    -- the shared loop must stay free of $ or systemd ExecStart would eat it
    p:run("test \"$(grep -c -F '$' " .. r .. "/usr/lib/systemd/system/rfkill.service)\" = \"0\"")
  end,
}
