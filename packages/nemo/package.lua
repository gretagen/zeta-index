return {
  name    = "nemo",
  version = "6.8.7",
  summary = "File manager for Cinnamon (Nautilus fork)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/nemo/nemo-6.8.7.tar.gz",
  sha256  = "44ce4617d25c2691045c9bb38c7769792eb54845dd4d9a872daf5d87fbbd1f93",
  deps    = { "at-spi2-core", "bash", "cairo", "cinnamon-desktop", "libdconf", "gdk-pixbuf", "glib", "glibc", "exempi", "gst-plugins-base-libs", "gstreamer", "gtk-layer-shell", "gtk3", "gvfs", "hicolor-icon-theme", "libjson-glib", "libexif", "gcc", "libgsf", "libX11", "libxmlb", "pango", "python", "python-cairo", "python-gobject", "wayland", "xapp" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/nemo && test -f " .. p.install_root .. "/usr/share/applications/nemo.desktop && ls " .. p.install_root .. "/usr/lib/nemo | grep -q .")
  end,
}
