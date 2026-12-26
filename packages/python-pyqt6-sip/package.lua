return {
  name    = "python-pyqt6-sip",
  version = "13.13.2-1",
  summary = "SIP bindings runtime for PyQt6 (Python module, Arch binary)",
  -- python-pyqt6 imports PyQt6.sip before anything else.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/python-pyqt6-sip/python-pyqt6-sip-13.13.2-1-x86_64.pkg.tar.zst",
  sha256  = "b4d46688a46662b0c617151e8bd7978273dede403d86168b4c99675e3bf0836c",
  deps    = { "glibc", "python" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/python3.14/site-packages/PyQt6/sip*.so | grep -q .")
  end,
}
