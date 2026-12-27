return {
  name    = "qt5compat",
  version = "6.12.1-1",
  summary = "Qt 5 compatibility libraries for Qt 6",
  -- Was a 6.8.2 source build, moved to Arch's qt6-5compat 6.12.1 for the
  -- same private ABI reason as qtsvg. Arch does not declare
  -- qt6-declarative here, but the GraphicalEffects QML plugins shipped
  -- in this payload link libQt6Qml and libQt6Quick, so qtdeclarative
  -- stays in the list. The private plugin also needs qtshadertools.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qt5compat/qt5compat-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "a61535914900a5b353d2f490e2a226ee7a6f8d843c14127c86581eb5728b0a0e",
  deps    = { "glibc", "icu", "gcc", "qtbase", "qtdeclarative", "qtshadertools" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Core5Compat.so.6")
  end,
}
