return {
  name    = "python-setproctitle",
  version = "1.3.8",
  summary = "Change the process title from Python (setproctitle)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-setproctitle/python-setproctitle-1.3.8.tar.gz",
  sha256  = "9c0f748731a01e120dd547ee439dbb8b1d674c01629110f2fc59895a7c5c1cd1",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/setproctitle && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import setproctitle; import importlib.metadata as m; assert m.version('setproctitle') == '1.3.8'; setproctitle.setproctitle('zeta-test')\"")
  end,
}
