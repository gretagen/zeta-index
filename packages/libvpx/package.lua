return {
  name    = "libvpx",
  version = "1.17.0",
  summary = "VP8/VP9 codec library (webm)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libvpx/libvpx-1.17.0.tar.gz",
  sha256  = "3022ce71fa22abec7fa6c86f3c726a4182e755c988f27312665698e389010a62",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("grep -q 'Version: 1.17.0' " .. p.install_root .. "/usr/lib/pkgconfig/vpx.pc && test -f " .. p.install_root .. "/usr/include/vpx/vpx_decoder.h && test -f " .. p.install_root .. "/usr/lib/libvpx.so")
  end,
}
