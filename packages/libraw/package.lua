return {
  name    = "libraw",
  version = "0.22.3",
  summary = "Library for reading RAW files from digital cameras",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libraw/libraw-0.22.3.tar.gz",
  sha256  = "48beac715a36678ea95bca170817c56129218870072203ecfacd7fd9e113b587",
  deps    = { "glibc", "gcc", "libjpeg-turbo", "lcms2" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/libraw/libraw.h && ls " .. p.install_root .. "/usr/lib/libraw.so.* >/dev/null 2>&1")
  end,
}
