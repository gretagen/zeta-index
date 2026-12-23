return {
  name    = "libvorbis",
  version = "1.3.7",
  summary = "Vorbis audio codec libraries",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libvorbis/libvorbis-1.3.7.tar.gz",
  sha256  = "d03915d78c29da0ff9665d232976e4944acc10bcabe25d53affa03f558930b8c",
  deps    = { "glibc", "gcc", "libogg" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libvorbis.so.0 && test -f " .. p.install_root .. "/usr/include/vorbis/codec.h && test -f " .. p.install_root .. "/usr/lib/pkgconfig/vorbis.pc && test -f " .. p.install_root .. "/usr/lib/pkgconfig/vorbisenc.pc")
  end,
}
