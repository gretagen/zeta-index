return {
  name    = "libgnomekbd",
  version = "1:3.28.1-1",
  summary = "Keyboard management library (libgnomekbd)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libgnomekbd/libgnomekbd-1:3.28.1-1.tar.gz",
  sha256  = "3812466a7fa118382d0ad165daab5c70e1c87def68f30f8516ce2838b7774389",
  deps    = { "cairo", "libdconf", "gdk-pixbuf", "glib", "glibc", "gtk3", "libX11", "libxklavier", "pango" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libgnomekbd.so* | grep -q . && ls " .. p.install_root .. "/usr/lib/pkgconfig/ | grep -q gnomekbd")
  end,
}
