return {
  name    = "efivar",
  version = "39",
  summary = "EFI variables storage tool and library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/efivar/efivar-39.tar.gz",
  sha256  = "c36369ca1d63f4ea266d16d94ce13c87fcfc0f855de8be820fda7231f1d94655",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/efivar && test -x " .. p.install_root .. "/usr/bin/efisecdb && test -f " .. p.install_root .. "/usr/lib/libefivar.so.1 && test -f " .. p.install_root .. "/usr/lib/libefisec.so.1 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/efivar.pc && test -f " .. p.install_root .. "/usr/share/man/man1/efivar.1 && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/efivar --help 2>&1 | grep -qi usage")
  end,
}
