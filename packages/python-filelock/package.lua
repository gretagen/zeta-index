return {
  name    = "python-filelock",
  version = "4.7.0",
  summary = "Cross-platform file locking library (Python module)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-filelock/python-filelock-4.7.0.tar.gz",
  sha256  = "703f63c27d027c936d5c0f16e910eb3a98c53e71e8b30e33435fbbed60597ffd",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/filelock && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import filelock; import importlib.metadata as m; assert m.version('filelock') == '4.7.0'\"")
  end,
}
