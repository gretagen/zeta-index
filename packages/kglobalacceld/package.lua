return {
  name    = "kglobalacceld",
  version = "6.3.6-2",
  summary = "KDE: Daemon providing Global Keyboard Shortcut (Accelerator) functionality",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kglobalacceld/kglobalacceld-6.3.6-2.tar.gz",
  sha256  = "147aa25e0d1b0ed3f036cf06bbe57dc9d72958ecbdf29d48413c1345fa622691",
  deps    = { "glibc", "qtbase", "gcc", "kconfig", "kcoreaddons", "kglobalaccel", "kio", "kjobwidgets", "kservice" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("find " .. p.install_root .. "/usr -type f | grep -q .")
  end,
}
