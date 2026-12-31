return {
  name    = "systemsettings",
  version = "6.3.6-2",
  summary = "KDE System Settings control center (systemsettings KCM shell)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/systemsettings/systemsettings-6.3.6-2.tar.gz",
  sha256  = "cd21f88baecbf340ecacdec522f74fbcd9e6dcb877f8d885486dbae7d7a4481a",
  deps    = { "glibc", "qtbase", "qtdeclarative", "extra-cmake-modules", "kauth", "kcrash", "kitemviews", "kitemmodels", "kcmutils", "ki18n", "kio", "kservice", "kiconthemes", "kwidgetsaddons", "kwindowsystem", "kxmlgui", "kdbusaddons", "kconfig", "kguiaddons", "kirigami", "kjobwidgets", "krunner", "knotifications", "kdoctools", "plasma-activities" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/systemsettings")
  end,
}
