return {
  name    = "qtspeech",
  version = "6.8.2-2",
  summary = "Qt 6 text-to-speech module",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtspeech/qtspeech-6.8.2-2.tar.gz",
  sha256  = "e12957f6a347ee1d9e30179ff43795b9465a87993ef5a17f5f52602eb330c8b2",
  deps    = { "glibc", "qtbase", "qtdeclarative", "qtmultimedia" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6TextToSpeech.so.6")
  end,
}
