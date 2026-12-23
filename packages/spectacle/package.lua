return {
  name    = "spectacle",
  version = "6.3.6",
  summary = "KDE screenshot and screen recording utility",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/spectacle/spectacle-6.3.6.tar.gz",
  sha256  = "c4b0317142b8370456db9b52ac4f7dc407809f07476cf9f7cb7cb9a7b22bdb51",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "qtwayland", "opencv", "wayland", "plasma-wayland-protocols", "layer-shell-qt", "kpipewire", "kconfig", "kcoreaddons", "kcrash", "kdbusaddons", "kglobalaccel", "kguiaddons", "ki18n", "kio", "kirigami", "knotifications", "prison", "kstatusnotifieritem", "kwidgetsaddons", "kwindowsystem", "kxmlgui" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/spectacle")
  end,
}
