return {
  name    = "qtwebchannel",
  version = "6.12.1-1",
  summary = "Qt 6 WebChannel module (Arch binary)",
  -- qtwebengine links this; new to the index alongside webengine.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtwebchannel/qtwebchannel-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "721b276c0bc1d82eed9fa17920810e9f672086b95e8aa3392662790026ebc929",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WebChannel.so.6")
  end,
}
