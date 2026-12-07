return {
  name    = "systemd-boot-cachyos-signed",
  version = "262.2_1-1",
  summary = "systemd-boot signed with the CachyOS Secure Boot key (EAC sidecar only)",
  url     = "https://mirror.cachyos.org/repo/x86_64/cachyos/systemd-boot-cachyos-signed-262.2_1-1-x86_64.pkg.tar.zst",
  sha256  = "5553a8bf9a99c9d92414414e9914fb035608aebf009c379af0d367257aadfca6",
  deps    = { "systemd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed"
      .. " && test -s " .. p.install_root .. "/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed")
  end,
}
