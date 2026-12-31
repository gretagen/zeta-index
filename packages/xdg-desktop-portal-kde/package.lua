return {
  name    = "xdg-desktop-portal-kde",
  version = "6.3.6",
  summary = "KDE backend for xdg desktop portals (chooser, screencast)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xdg-desktop-portal-kde/xdg-desktop-portal-kde-6.3.6.tar.gz",
  sha256  = "979e68ebee489e177410c9a45ddabfc27a34e5558f35599c521701411bf29037",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "qtwayland", "kwayland", "wayland", "plasma-wayland-protocols", "xkbcommon", "kconfig", "kcoreaddons", "kcrash", "kglobalaccel", "kguiaddons", "ki18n", "kiconthemes", "kio", "kirigami", "knotifications", "kservice", "kstatusnotifieritem", "kwidgetsaddons", "kwindowsystem" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'xdg-desktop-portal-kde' -type f | grep -q . && find " .. p.install_root .. "/usr -name '*xdg-desktop-portal-kde*.service' -o -name 'org.freedesktop.impl.portal.desktop.kde*' | grep -q .")
  end,
}
