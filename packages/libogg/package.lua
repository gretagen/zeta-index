return {
  name    = "libogg",
  version = "1.3.6",
  summary = "Ogg bitstream container library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libogg/libogg-1.3.6.tar.gz",
  sha256  = "c918d3e3e8fa8fdb77dbca1bc487a9a7376f9f4ac1a0b834ee865b663a5a7aec",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libogg.so.0 && test -f " .. p.install_root .. "/usr/include/ogg/ogg.h && test -f " .. p.install_root .. "/usr/lib/pkgconfig/ogg.pc")
  end,
}
