return {
  name    = "qutebrowser",
  version = "3.7.0-1",
  summary = "Keyboard-driven, vim-like browser based on Python and Qt (Arch binary)",
  -- Arch's any-arch package (pure Python; the compiled part is the
  -- PyQt6 chain). python-jinja2 in this index is what Arch now calls
  -- python-jinja; qutebrowser imports the jinja2 module either way.
  -- The gate is file assertions: launching a browser would open a
  -- window on the session, so the runtime check is the version run
  -- after install instead.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qutebrowser/qutebrowser-3.7.0-1-any.pkg.tar.zst",
  sha256  = "4d029545eda912d2df3211f3bba3bba1b2f1f3c798025fb341870e463fafd610",
  deps    = { "python", "python-jinja2", "python-yaml", "python-pyqt6",
              "python-pyqt6-webengine", "qtbase", "python-pyqt6-sip", "python-pyqt6", "python-pyqt6-webengine", },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/qutebrowser"
      .. " && test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/qutebrowser/app.py")
  end,
}
