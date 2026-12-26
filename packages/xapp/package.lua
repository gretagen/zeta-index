return {
  name    = "xapp",
  version = "3.4.5",
  summary = "Common library for the X-Apps project (xapp)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xapp/xapp-3.4.5.tar.gz",
  sha256  = "2477b64dfac29c0d79c8fc31d6614112bcae308dc0b8dd199dfc68bb3eddb831",
  deps    = { "bash", "cairo", "libdconf", "gdk-pixbuf", "glib", "glibc", "gtk-layer-shell", "gtk3", "hicolor-icon-theme", "libdbusmenu-gtk3", "gcc", "libgnomekbd", "libX11", "pango", "python", "python-gobject", "python-setproctitle", "wayland", "xapp-symbolic-icons" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libxapp.so* | grep -q . && test -f $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/gi/overrides/XApp.py && ls " .. p.install_root .. "/usr/lib/girepository-1.0/ | grep -q XApp")
  end,
}
