return {
  name    = "util-linux",
  version = "2.42-2",
  summary = "Essential Linux system utilities (mount, losetup, fdisk, blkid, agetty, lsblk, etc.)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/util-linux/util-linux-2.42-2.tar.gz",
  sha256  = "85435f14cbb15dd565f05c390f382e3a444c30487d87e39997b419a083ad414e",
  deps    = { "glibc", "systemd-libs", "pam", "libz", "file", "libcap-ng", "libxcrypt", "ncurses", "readline" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/mount -a -x " .. r .. "/usr/sbin/agetty -a -x " .. r .. "/usr/bin/lsblk")
    -- rfkill ships with the binary it drives
    p:run("test -x " .. r .. "/usr/sbin/rfkill")
    -- openrc: init script plus the enablement rc-update would create
    p:run("test -x " .. r .. "/etc/init.d/rfkill")
    p:run("test -L " .. r .. "/etc/runlevels/default/rfkill")
    -- runit: supervised run script and its sv control shim
    p:run("test -x " .. r .. "/etc/service/rfkill/run && test -x " .. r .. "/etc/service/rfkill/control")
    -- dinit: the live-tested host definition, verbatim, plus boot.d enablement
    p:run("test -f " .. r .. "/etc/dinit.d/rfkill")
    p:run("grep -q 'waits-for: iwd' " .. r .. "/etc/dinit.d/rfkill")
    p:run("grep -q 'restart = false' " .. r .. "/etc/dinit.d/rfkill")
    p:run("test -L " .. r .. "/etc/dinit.d/boot.d/rfkill")
    -- shepherd drop-in, auto-loaded by /etc/shepherd.scm
    p:run("test -f " .. r .. "/etc/shepherd.d/rfkill.scm")
    -- systemd: oneshot-style loop that never holds the boot open, plus enablement
    p:run("test -f " .. r .. "/usr/lib/systemd/system/rfkill.service")
    p:run("grep -q 'Type=simple' " .. r .. "/usr/lib/systemd/system/rfkill.service")
    p:run("test -L " .. r .. "/usr/lib/systemd/system/multi-user.target.wants/rfkill.service")
    -- the shared loop must stay free of $ or systemd ExecStart would eat it
    -- (p:run prefixes assignments, so a leading ! would never negate)
    p:run("test \"$(grep -c -F '$' " .. r .. "/usr/lib/systemd/system/rfkill.service)\" = \"0\"")
  end,
}
