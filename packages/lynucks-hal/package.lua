return {
  name    = "lynucks-hal",
  version = "7.4.0",
  summary = "Lynucks 7.4.0-hal system kernel (modules and initramfs included)",
  url     = "https://raw.githubusercontent.com/gretagen/hal-lynucks/refs/heads/main/packages/lynucks-hal/lynucks-hal-7.4.0.tar.gz",
  sha256  = "61ecc0fee75b47bfa6ced3d966268e99491e76243d3fcc7483003a1464fe43f6",
  deps    = {  },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/boot/vmlinuz-7.4.0-hal"
      .. " && test -s " .. p.install_root .. "/boot/initramfs-7.4.0-hal.img"
      .. " && test -f " .. p.install_root .. "/boot/config-7.4.0-hal"
      .. " && test -d " .. p.install_root .. "/lib/modules/7.4.0-hal/kernel"
      .. " && test -f " .. p.install_root .. "/usr/share/zeta/hooks/lynucks-hal-boot.hook")
  end,
}
