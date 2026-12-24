return {
  name    = "quazip",
  version = "1.7.2",
  summary = "Qt/C++ zip library (read and write zip files)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/quazip/quazip-1.7.2.tar.gz",
  sha256  = "a4fdac8a35f143771d450684911f516a60959a4f28f86d2b37bec89d678f8e31",
  deps    = { "glibc", "gcc", "qtbase", "qt5compat" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libquazip*.so* >/dev/null 2>&1")
  end,
}
