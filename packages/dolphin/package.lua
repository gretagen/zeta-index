return {
  name    = "dolphin",
  version = "25.12.4",
  summary = "KDE file manager",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/dolphin/dolphin-25.12.4.tar.gz",
  sha256  = "32d5b3293f10738124860a92fd8978077571ea8ac52454022989db8db66d02d9",
  deps    = { "glibc", "gcc", "qtbase", "qtmultimedia", "baloo", "kbookmarks", "kcodecs", "kcolorscheme", "kcompletion", "kconfig", "kcoreaddons", "kcrash", "kdbusaddons", "kfilemetadata", "kguiaddons", "ki18n", "kiconthemes", "kio", "kcmutils", "knewstuff", "knotifications", "kparts", "kservice", "ktextwidgets", "kuserfeedback", "kwidgetsaddons", "kwindowsystem", "kxmlgui", "solid" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/dolphin && find " .. p.install_root .. "/usr -path '*kf6/parts/dolphinpart.so' | grep -q .")
  end,
}
