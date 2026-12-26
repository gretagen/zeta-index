return {
  name    = "python-pyqt6",
  version = "6.12.2-1",
  summary = "Python bindings for Qt 6 (PyQt6, Arch binary)",
  -- cp314 extension modules: matches this system's python 3.14. Built
  -- against Qt 6.12, which is why qtbase had to move to 6.12.1.
  -- Ships pylupdate6/pyuic6 tooling next to the bindings.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-pyqt6/python-pyqt6-6.12.2-1-x86_64.pkg.tar.zst",
  sha256  = "41630cead8cc916ca6a6eb91910ea1425baab825001e53626d488d626e50ef5c",
  deps    = { "glibc", "gcc", "python", "python-pyqt6-sip", "qtbase" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/PyQt6/QtCore.abi3.so"
      .. " && test -x " .. p.install_root .. "/usr/bin/pyuic6")
  end,
}
