return {
  name    = "python-cairo",
  version = "1.29.2",
  summary = "Python bindings for cairo",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-cairo/python-cairo-1.29.2.tar.gz",
  sha256  = "14a786714d0c5b40ec47c3534596587e1476a0cf80cf58ba83714328796832d8",
  deps    = { "glibc", "cairo", "python" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -d " .. p.install_root .. "/usr/lib/python3.14/site-packages/pycairo-1.29.2.dist-info && PYTHONPATH=" .. p.install_root .. "/usr/lib/python3.14/site-packages python3 -c \"import cairo; assert cairo.__file__.startswith('" .. p.install_root .. "/usr/lib/python3.14/site-packages/cairo/'), cairo.__file__\"")
  end,
}
