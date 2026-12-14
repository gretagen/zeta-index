return {
  name    = "qtshadertools",
  version = "6.8.2-2",
  summary = "Qt 6 ShaderTools libraries",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtshadertools/qtshadertools-6.8.2-2.tar.gz",
  sha256  = "cffd4efa1396483840864a8dcb63af0662253f660268fc1e277836a302d134de",
  deps    = { "glibc", "qtbase", "xkbcommon" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6ShaderTools.so.6")
  end,
}
