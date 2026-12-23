return {
  name    = "kpty",
  version = "6.13.0",
  summary = "KPty library, pseudo-terminal access for KDE",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kpty/kpty-6.13.0.tar.gz",
  sha256  = "47d3df8527e7742bc4a290c111a07d5bf5ce4bca7dd12278ff01803120e130d7",
  deps    = { "glibc", "gcc", "qtbase", "kcoreaddons", "ki18n" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libKF6Pty.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'KF6PtyConfig.cmake' | grep -q .")
  end,
}
