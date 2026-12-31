return {
  name    = "plasma-desktop",
  version = "6.3.6-2",
  summary = "Plasma desktop containments, applets and KCMs",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/plasma-desktop/plasma-desktop-6.3.6-2.tar.gz",
  sha256  = "afe8f1ae6b1cfc4e26a9f2dcee20db91677ec40130fd02ad66313bd1dbb15ada",
  deps    = { "glibc", "qtbase", "gcc", "qtdeclarative", "qtsvg", "qtwayland", "attica", "baloo", "breeze", "kactivitymanagerd", "kcmutils", "kcodecs", "kcompletion", "kconfig", "kconfigwidgets", "kcoreaddons", "kcrash", "kdbusaddons", "kded", "kfilemetadata", "kglobalaccel", "kguiaddons", "ki18n", "kiconthemes", "kio", "kio-extras", "kirigami-addons", "kitemmodels", "kitemviews", "kjobwidgets", "knewstuff", "knotifications", "knotifyconfig", "kpackage", "kparts", "krunner", "kservice", "ktextwidgets", "unitconversion", "kwidgetsaddons", "kwindowsystem", "kxmlgui", "libksysguard", "libplasma", "plasma-activities", "plasma-activities-stats", "plasma-workspace", "qqc2-desktop-style", "solid", "sonnet", "wayland", "wayland-protocols", "kwayland", "phonon", "libXkbfile", "kwin", "ibus" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("find " .. p.install_root .. "/usr -type f | grep -q .")
  end,
}
