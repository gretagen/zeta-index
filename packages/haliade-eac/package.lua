return {
  name    = "haliade-eac",
  version = "1.0.0",
  summary = "mkinitcpio hook + config + helper for the CachyOS EAC kernel",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/haliade-eac/haliade-eac-1.0.0.tar.gz",
  sha256  = "2f01232707f7e2e5ded39503dcdfefb74f53fe78b19e37389a5696dac8e55f85",
  deps    = { "mkinitcpio", "linux-cachyos-eac" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && test -f " .. p.install_root .. "/etc/mkinitcpio-eac.conf && test -x " .. p.install_root .. "/usr/lib/haliade/build-eac-initramfs.sh && grep -q 'add_file /usr/sbin/switch_root /usr/bin/switch_root' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/sbin/blkid /usr/bin/blkid' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/lib/systemd/udevadm' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/lib64/libc.so.6 /usr/lib/libc.so.6' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'add_file /usr/lib64/libm.so.6 /usr/lib/libm.so.6' " .. p.install_root .. "/usr/lib/initcpio/install/haliade-eac-fix && grep -q 'haliade-eac-fix' " .. p.install_root .. "/etc/mkinitcpio-eac.conf && grep -q 'HOOKS=(base udev haliade-eac-fix' " .. p.install_root .. "/etc/mkinitcpio-eac.conf")
  end,
}
