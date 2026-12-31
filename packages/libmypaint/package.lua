return {
  name    = "libmypaint",
  version = "1.6.1",
  summary = "MyPaint brushstroke rendering library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libmypaint/libmypaint-1.6.1.tar.gz",
  sha256  = "b1ef375e8c53d615ed1fdfa57cc04e36feb0a72930fb11e3107b69bc60c5cec5",
  deps    = { "glibc", "gcc", "glib", "json-c" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/libmypaint/mypaint-config.h && test -f " .. p.install_root .. "/usr/lib/libmypaint.so && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libmypaint.pc")
  end,
}
