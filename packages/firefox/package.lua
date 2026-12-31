return {
  name    = "firefox",
  version = "162.0",
  summary = "Mozilla Firefox web browser (standalone build)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/firefox/firefox-162.0.tar.xz",
  sha256  = "6d6a60f6487b0c46543ac432a054830e5dcdba3416343075618e00d82d67fb05",
  deps    = { "glibc", "alsa-lib", "at-spi2-core", "cairo", "fontconfig", "freetype", "gdk-pixbuf", "glib", "glycin", "gtk3", "libX11", "libXcomposite", "libXcursor", "libXdamage", "libXext", "libXfixes", "libXi", "libXrandr", "libXrender", "libxcb", "pango", "pciutils" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/firefox && test -f " .. p.install_root .. "/usr/lib/firefox/application.ini && " .. p.install_root .. "/usr/lib/firefox/firefox --version | grep -q 162.0")
  end,
}
