return {
  name    = "python-packaging",
  version = "26.4",
  summary = "Core utilities for Python packages (packaging)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-packaging/python-packaging-26.4.tar.gz",
  sha256  = "822b22c5f66c8b7d701d588263915d667e3aa0accdb5f27474893fffa3371a5c",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/packaging && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import packaging; import importlib.metadata as m; assert m.version('packaging') == '26.4'\"")
  end,
}
