return {
  name    = "python-fonttools",
  version = "4.69.1",
  summary = "Library to manipulate font files from Python (ttx)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-fonttools/python-fonttools-4.69.1.tar.gz",
  sha256  = "54fe7f3cde8e8c05a859d76ae1cf7c812a57f7fbb760638cb6de15308d8e862f",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/fontTools && test -x " .. p.install_root .. "/usr/bin/ttx && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import fontTools; import importlib.metadata as m; assert m.version('fonttools') == '4.69.1'\" && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) " .. p.install_root .. "/usr/bin/ttx --version | grep -q 4.69.1")
  end,
}
