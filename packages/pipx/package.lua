return {
  name    = "pipx",
  version = "1.22.0",
  summary = "Install Python CLI apps in isolated virtual environments",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/pipx/pipx-1.22.0.tar.gz",
  sha256  = "a55867a54b1f3edb164b283a7074fae02d0aa1ffaf8b63067632c05ee19bc40f",
  deps    = { "python", "pip", "python-argcomplete", "python-filelock", "python-packaging", "python-platformdirs", "python-userpath" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/pipx && test -d $(echo " .. p.install_root .. "/usr/lib/python*/site-packages)/pipx && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python*/site-packages) python3 -c \"import pipx; import importlib.metadata as m; assert m.version('pipx') == '1.22.0'\"")
  end,
}
