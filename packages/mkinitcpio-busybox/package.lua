return {
  name    = "mkinitcpio-busybox",
  version = "1.36.1-1",
  summary = "Base initramfs tools: the busybox mkinitcpio embeds (Arch binary)",
  -- Arch split this out of mkinitcpio; our mkinitcpio-41 payload's
  -- install/base runs /usr/lib/initcpio/busybox --list to create every
  -- applet symlink (including /usr/bin/ash for the udev/keymap hook
  -- scripts) and adds busybox itself. Without this package the base
  -- hook silently produces an initramfs with no ash, no busybox and no
  -- libc chain, which boots into a kernel panic.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/mkinitcpio-busybox/mkinitcpio-busybox-1.36.1-1-x86_64.pkg.tar.zst",
  sha256  = "573182e5dc39f49146d73e201bb2193372cc514e3a0fd09128205717a4fb558d",
  deps    = { "glibc", "libxcrypt" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/lib/initcpio/busybox")
    -- the applet list is what install/base iterates to create /usr/bin/ash
    p:run(p.install_root .. "/usr/lib/initcpio/busybox --list | grep -qx ash")
  end,
}
