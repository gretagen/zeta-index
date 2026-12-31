return {
  name    = "baloo",
  version = "6.13.0-2",
  summary = "KDE: Baloo is a framework for searching and managing metadata.",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/baloo/baloo-6.13.0-2.tar.gz",
  sha256  = "11da07070aa2e0a6da6001b2834663531a9eae4e2f47da516a94abbaf4461bd8",
  deps    = { "glibc", "qtbase", "gcc", "qtdeclarative", "kconfig", "kcoreaddons", "kcrash", "kdbusaddons", "kfilemetadata", "ki18n", "kidletime", "kio", "solid", "lmdb" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("find " .. p.install_root .. "/usr -type f | grep -q .")
  end,
}
