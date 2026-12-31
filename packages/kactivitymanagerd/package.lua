return {
  name    = "kactivitymanagerd",
  version = "6.3.6-2",
  summary = "KDE: System service to manage user's activities, track the usage patterns etc.",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kactivitymanagerd/kactivitymanagerd-6.3.6-2.tar.gz",
  sha256  = "f1b4a55577273062fc6fb92094b45ceaa21f8a1273cfbc3f30c28b3fb18928f2",
  deps    = { "glibc", "qtbase", "gcc", "kauth", "kcodecs", "kconfig", "kconfigwidgets", "kcoreaddons", "kcrash", "kdbusaddons", "kglobalaccel", "ki18n", "kio", "kservice", "kwidgetsaddons", "kxmlgui" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("find " .. p.install_root .. "/usr -type f | grep -q .")
  end,
}
