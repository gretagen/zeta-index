return {
  name    = "haliade-eac",
  version = "1.0.0",
  summary = "mkinitcpio hook + config + helper for the CachyOS EAC kernel",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/haliade-eac/haliade-eac-1.0.0.tar.gz",
  sha256  = "991036f71463f7c32e1b744072e0508bd3e54aff405890d9cd1de45e4d43640c",
  deps    = { "mkinitcpio", "linux-cachyos-eac" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && test -f " .. p.install_root .. "/etc/mkinitcpio-eac.conf && test -x " .. p.install_root .. "/usr/lib/haliade/build-eac-initramfs.sh && grep -q 'add_file /usr/sbin/switch_root /usr/bin/switch_root' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/sbin/blkid /usr/bin/blkid' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/lib/systemd/udevadm' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'haliade-eac-fix' " .. p.install_root .. "/etc/mkinitcpio-eac.conf && grep -q 'HOOKS=(base udev haliade-eac-fix' " .. p.install_root .. "/etc/mkinitcpio-eac.conf")
  end,
}
