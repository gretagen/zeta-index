return {
  name    = "qtshadertools",
  version = "6.12.1-1",
  summary = "Qt 6 ShaderTools libraries",
  -- Was a 6.8.2 source build, moved to Arch's qt6-shadertools 6.12.1 to
  -- sit on the same Qt snapshot as qtbase. 6.12 mangled the private
  -- symbols a 6.8 build expects, and qt5compat's GraphicalEffects
  -- plugin links this library.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtshadertools/qtshadertools-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "53960893cfd4e8e73733428cb45cdc850cafcb83b994aaac8cdddf5b7765a8fe",
  deps    = { "glibc", "gcc", "qtbase" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6ShaderTools.so.6")
  end,
}
