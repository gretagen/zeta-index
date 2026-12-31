return {
  name    = "libgsf",
  version = "1.14.62",
  summary = "I/O abstraction library for structured file formats",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libgsf/libgsf-1.14.62.tar.gz",
  sha256  = "9983fde65ee486150793ba800785750ecf41eca51b2f671b1b6ff76cc9581aec",
  deps    = { "bzip2", "gdk-pixbuf", "glib", "glibc", "libxml2", "libz" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libgsf-1.so* | grep -q . && ls " .. p.install_root .. "/usr/lib/pkgconfig/ | grep -q libgsf")
  end,
}
