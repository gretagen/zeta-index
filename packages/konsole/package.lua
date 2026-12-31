return {
  name    = "konsole",
  version = "26.08.2",
  summary = "KDE terminal emulator",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/konsole/konsole-26.08.2.tar.gz",
  sha256  = "fdcc7d4f49c34b241a3e1dfcbd2c3bfaee3b3f54ea8501cae6a9b86f89986e0a",
  deps    = { "glibc", "gcc", "qtbase", "qtmultimedia", "icu", "libssh", "libX11", "kpty", "kbookmarks", "kconfig", "kconfigwidgets", "kcoreaddons", "kcrash", "kdbusaddons", "kglobalaccel", "kguiaddons", "ki18n", "kiconthemes", "kio", "knewstuff", "knotifications", "knotifyconfig", "kparts", "kservice", "ktextwidgets", "kwidgetsaddons", "kwindowsystem", "kxmlgui" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/konsole && find " .. p.install_root .. "/usr -path '*kf6/parts/konsolepart.so' | grep -q .")
  end,
}
