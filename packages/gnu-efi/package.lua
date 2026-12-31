return {
  name    = "gnu-efi",
  version = "4.0.4",
  summary = "GNU EFI development toolchain",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gnu-efi/gnu-efi-4.0.4.tar.gz",
  sha256  = "8b438ea3f125f26640336667c7d6976317f26be3edd4d595be7ac7719d7359bb",
  deps    = {},
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/efi/efi.h && test -f " .. p.install_root .. "/usr/include/efi/x86_64/efibind.h && test -f " .. p.install_root .. "/usr/lib/crt0-efi-x86_64.o && test -f " .. p.install_root .. "/usr/lib/libefi.a && test -f " .. p.install_root .. "/usr/lib/libgnuefi.a && test -f " .. p.install_root .. "/usr/lib/elf_x86_64_efi.lds && grep -q '^prefix=/usr$' " .. p.install_root .. "/usr/lib/pkgconfig/gnu-efi.pc && ! test -d " .. p.install_root .. "/usr/lib/gnuefi")
  end,
}
