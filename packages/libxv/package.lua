-- libxv — 1.0.13: X Video extension library, mirrored from Arch. Not in
-- the index before; required by nvidia-settings (upstream .PKGINFO).
--
-- deps from upstream .PKGINFO: libxext, libx11, glibc, xorgproto —
-- Arch names mapped to zeta (libxext → libXext, libx11 → libX11).
--
-- License: MIT.

return {
  name         = "libxv",
  version      = "1.0.13",
  summary      = "X Video extension library (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/libxv-1.0.13-1-x86_64.pkg.tar.zst",
  sha256       = "9cae2311e50945fd5144575aa010da6009ca85d68a492f253920ac16c936e290",
  deps         = { "libXext", "libX11", "glibc", "xorgproto" },
  archive      = { strip = 1 },
  test         = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libXv.so.1")
  end,
}
