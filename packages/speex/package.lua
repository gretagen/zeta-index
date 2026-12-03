return {
  name    = "speex",
  version = "1.2.1",
  summary = "Speex speech codec library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/speex/speex-1.2.1.tar.gz",
  sha256  = "65bd176b8feb4ae8830dd86bb0723ba3c079fff047b6a9dbe66f56b0229b15cd",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("grep -q 'Version: 1.2.1' " .. p.install_root .. "/usr/lib/pkgconfig/speex.pc && test -f " .. p.install_root .. "/usr/include/speex/speex.h && test -f " .. p.install_root .. "/usr/lib/libspeex.so")
  end,
}
