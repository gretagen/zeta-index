return {
  name    = "polkit-kde-agent",
  version = "6.3.6",
  summary = "polkit authentication agent for KDE Plasma sessions",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/polkit-kde-agent/polkit-kde-agent-6.3.6.tar.gz",
  sha256  = "1a28077b7488ef40c3f6d8aa6d2a331f80e70bb3bd24711bb386c0f9c6871336",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "polkit-qt-1", "kcoreaddons", "kcrash", "kdbusaddons", "ki18n", "kwindowsystem" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'polkit-kde-authentication-agent-1' -type f | grep -q .")
  end,
}
