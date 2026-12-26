return {
  name    = "python-userpath",
  version = "1.9.2",
  summary = "PATH manipulation library (userpath, Python module)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-userpath/python-userpath-1.9.2.tar.gz",
  sha256  = "4d0427dd392aa1b224a3283eaff6514ea9330840c9d1d5ac790d863b8c0d95c4",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/userpath && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import userpath; import importlib.metadata as m; assert m.version('userpath') == '1.9.2'\"")
  end,
}
