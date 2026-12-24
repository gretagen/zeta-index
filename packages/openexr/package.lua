return {
  name    = "openexr",
  version = "3.5.5",
  summary = "EXR image format library (IlmBase/OpenEXR)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/openexr/openexr-3.5.5.tar.gz",
  sha256  = "6a6d6856a7821dc50be4b36185c0123daf366f0cce91c6f3d0925ffdcfac7d73",
  deps    = { "glibc", "gcc", "imath", "libdeflate" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/OpenEXR/ImfHeader.h && test -f " .. p.install_root .. "/usr/lib/cmake/OpenEXR/OpenEXRConfig.cmake")
  end,
}
