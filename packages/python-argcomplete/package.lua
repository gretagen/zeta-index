return {
  name    = "python-argcomplete",
  version = "3.9.3",
  summary = "Shell completion for argparse (Python module)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-argcomplete/python-argcomplete-3.9.3.tar.gz",
  sha256  = "1be046261b1b65209b912a3c3f6273efb5d78c540982c335bb3fcd6259431778",
  deps    = { "python" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/argcomplete && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import argcomplete; import importlib.metadata as m; assert m.version('argcomplete') == '3.9.3'\"")
  end,
}
