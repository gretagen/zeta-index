return {
  name    = "powerdevil",
  version = "6.3.6",
  summary = "Power management daemon and KCM for Plasma",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/powerdevil/powerdevil-6.3.6.tar.gz",
  sha256  = "b2308e3fc22fa19402c8be309faa03b39edb7d6ab462369a0a5c596cb9c032f7",
  deps    = { "glibc", "gcc", "qtbase", "qtwayland", "qcoro", "libcap", "systemd-libs", "libxcb", "libXrandr", "wayland", "plasma-wayland-protocols", "libkscreen", "plasma-workspace", "plasma-activities", "kauth", "kconfig", "kcoreaddons", "kcrash", "kdbusaddons", "kglobalaccel", "ki18n", "kidletime", "kio", "kitemmodels", "kirigami", "kcmutils", "knotifications", "krunner", "kservice", "solid", "kwindowsystem", "kxmlgui" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/lib64/libexec/org_kde_powerdevil && test -x " .. p.install_root .. "/usr/lib64/libexec/kf6/kauth/backlighthelper && find " .. p.install_root .. "/usr -name 'powerdevil_dpmsaction.so' | grep -q .")
  end,
}
