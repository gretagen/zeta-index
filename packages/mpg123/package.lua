return {
  name    = "mpg123",
  version = "1.33.7",
  summary = "MPEG audio decoder library and player",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/mpg123/mpg123-1.33.7.tar.gz",
  sha256  = "8fe283330165bc0399a362f1e5d6921fb6ec1cf89205e1c9fa56352678c55066",
  deps    = { "glibc", "gcc", "pulseaudio", "sdl2", "openal", "portaudio", "sndio" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/mpg123 && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/mpg123 --version | grep -q '1.33.7' && grep -q 'Version: 1.33.7' " .. p.install_root .. "/usr/lib/pkgconfig/libmpg123.pc")
  end,
}
