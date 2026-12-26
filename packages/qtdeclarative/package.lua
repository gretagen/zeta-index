return {
  name    = "qtdeclarative",
  version = "6.12.1-1",
  summary = "Qt 6 declarative (QML) libraries (Arch binary)",
  -- Moved from the 6.8.2 source build to Arch's qt6-declarative so it
  -- matches qtbase 6.12: qtwebengine links libQt6Qml and is built
  -- against 6.12. qtshadertools/qtsvg/krb5/keyutils were build-time
  -- features of the source build, not runtime needs.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtdeclarative/qtdeclarative-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "381988b21cc4d6fbfb8007a247f19f1b9ab3f17555fb9d43c33739ce25477cc7",
  deps    = { "glibc", "gcc", "qtbase" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Qml.so.6 && test -e " .. p.install_root .. "/usr/lib/libQt6Quick.so.6")
  end,
}
