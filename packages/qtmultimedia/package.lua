return {
  name    = "qtmultimedia",
  version = "6.8.2-2",
  summary = "Qt 6 multimedia (audio/video) module",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtmultimedia/qtmultimedia-6.8.2-2.tar.gz",
  sha256  = "4b70a5b812d739f964a16fc9150faced136e04017837d653306c82dc27aef8ee",
  deps    = { "glibc", "qtbase", "gcc", "qtdeclarative", "ffmpeg", "pulseaudio" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Multimedia.so.6 && test -e " .. p.install_root .. "/usr/plugins/multimedia/libffmpegmediaplugin.so && test -e " .. p.install_root .. "/usr/qml/QtMultimedia/libquickmultimediaplugin.so && ! test -e " .. p.install_root .. "/usr/plugins/multimedia/libgstreamermediaplugin.so")
  end,
}
