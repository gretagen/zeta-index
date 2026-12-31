return {
  name    = "flac",
  version = "1.5.0",
  summary = "Free Lossless Audio Codec library and tools",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/flac/flac-1.5.0.tar.gz",
  sha256  = "d545e5d2dc25bc143f537645659289c35ca1424b2d8845bdeb7e4eabb64dc5e3",
  deps    = { "glibc", "gcc", "libz" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/flac && " .. p.install_root .. "/usr/bin/flac --version | grep -q '1.5.0' && grep -q 'Version: 1.5.0' " .. p.install_root .. "/usr/lib/pkgconfig/flac.pc && test -f " .. p.install_root .. "/usr/include/FLAC/format.h")
  end,
}
