return {
  name    = "maim",
  version = "5.8.2-2",
  summary = "Screenshot utility that takes a shot of the screen X11 (maim = make image magick)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/maim/maim-5.8.2-2.tar.gz",
  sha256  = "c1e668f26e11ca3a830514b1ba144bc8af8ea66bd9a5b3f3cafb81cf1ee326c9",
  deps    = { "glibc", "gcc", "libgcc", "libstdc++", "slop", "libX11", "libXext", "libpng", "libXfixes", "libXcomposite", "libXrandr", "libjpeg-turbo", "libXrender", "libwebp" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/maim && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/maim --version && ! readelf -d " .. p.install_root .. "/usr/bin/maim | grep -q libicu")
  end,
}
