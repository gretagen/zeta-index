return {
  name    = "bluedevil",
  version = "6.3.6",
  summary = "Bluetooth management for Plasma (KCM and kded daemon)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/bluedevil/bluedevil-6.3.6.tar.gz",
  sha256  = "2c9e44445c02a7db4c43e7455a5a628e6a89ad01570862c984cfff51f5a99d85",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "bluez-qt", "shared-mime-info", "libplasma", "kirigami", "kconfig", "kcoreaddons", "kdbusaddons", "ki18n", "kio", "kcmutils", "kjobwidgets", "knotifications", "kservice", "ksvg", "kwidgetsaddons", "kwindowsystem" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -iname '*bluedevil*' -type f | grep -q .")
  end,
}
