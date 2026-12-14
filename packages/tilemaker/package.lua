return {
  name    = "tilemaker",
  version = "0.96.0",
  summary = "Tiling window manager forked from Window Maker",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/tilemaker/tilemaker-0.96.0.tar.gz",
  sha256  = "cd2c241640f075f0885e64541be060fa1c4d6693df4684a7f7ddae222909da57",
  deps    = { "glibc", "util-linux", "libz", "glib", "pango", "freetype", "fontconfig", "harfbuzz", "libpng", "libjpeg-turbo", "giflib", "libtiff", "libwebp", "libjxl", "libarchive", "libexif", "libX11", "libXau", "libXdmcp", "libxcb", "libXext", "libXrender", "libXft", "libXinerama", "libXmu", "libXpm", "libXrandr", "libXres", "libXt", "libICE", "libSM" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/tilemaker && test -f " .. p.install_root .. "/usr/lib/libWMaker.so && test -f " .. p.install_root .. "/usr/etc/Tilemaker/WMRootMenu && test -f " .. p.install_root .. "/usr/share/xsessions/tilemaker.desktop && test -f " .. p.install_root .. "/usr/share/man/man1/tilemaker.1 && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/tilemaker --version | grep -q 'tilemaker 0.96.0'")
  end,
}
