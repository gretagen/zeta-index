return {
  name    = "qt5compat",
  version = "6.8.2-2",
  summary = "Qt 5 compatibility libraries for Qt 6",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qt5compat/qt5compat-6.8.2-2.tar.gz",
  sha256  = "1aa05316b659adf0a1f3c3146bc722746b1f567e5e4ae892eeb52cf681703fb9",
  -- The QML GraphicalEffects private plugin shipped here links
  -- libQt6ShaderTools.so.6, which qtshadertools owns.
  deps    = { "glibc", "qtbase", "qtdeclarative", "qtshadertools" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Core5Compat.so.6")
  end,
}
