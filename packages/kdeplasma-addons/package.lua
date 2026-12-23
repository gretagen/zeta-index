return {
  name    = "kdeplasma-addons",
  version = "6.3.6",
  summary = "Plasma applets, runners and data engines",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kdeplasma-addons/kdeplasma-addons-6.3.6.tar.gz",
  sha256  = "bc900f769c09c431a7be49aff6c5b9ab4bb53e0c9aca406955ec39956fa18cbf",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "icu", "libplasma", "plasma5support", "kauth", "kconfig", "kconfigwidgets", "kcoreaddons", "kdbusaddons", "kdeclarative", "kglobalaccel", "kholidays", "ki18n", "kio", "kcmutils", "kjobwidgets", "knotifications", "kpackage", "krunner", "kservice", "kirigami-addons", "sonnet", "unitconversion", "kxmlgui" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name '*.so' -path '*plasma*' | grep -q . && find " .. p.install_root .. "/usr/share -path '*plasmoids*' -type d | grep -q .")
  end,
}
