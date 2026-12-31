return {
  name    = "print-manager",
  version = "6.3.6",
  summary = "Printer configuration and print queue for Plasma",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/print-manager/print-manager-6.3.6.tar.gz",
  sha256  = "3bcefa04cbd894aaf68b233b0897f869c2f8c4690e24d626ecc2d82d13a5f2b8",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "libcups", "libplasma", "kconfig", "kconfigwidgets", "kcoreaddons", "kdbusaddons", "kiconthemes", "ki18n", "kcmutils", "kirigami", "kio", "knotifications", "kwidgetsaddons", "kwindowsystem" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/kde-print-queue && find " .. p.install_root .. "/usr -path '*kf6/kded/printmanager.so' | grep -q . && find " .. p.install_root .. "/usr -name 'kcm_printer_manager.so' | grep -q .")
  end,
}
