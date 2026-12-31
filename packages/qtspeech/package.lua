return {
  name    = "qtspeech",
  version = "6.12.1-1",
  summary = "Qt 6 text-to-speech module",
  -- Was a 6.8.2 source build, moved to Arch's qt6-speech 6.12.1 for the
  -- private ABI reason described in qtsvg: libQt6TextToSpeech referenced
  -- QObjectPrivate and QFactoryLoader symbols that 6.12 no longer
  -- exports, and kate, dolphin and ktexteditor all link it. Two of the
  -- three backend plugins it ships, flite and speech-dispatcher, link
  -- libflite and libspeechd, which this index does not carry, so only
  -- the mock backend loads here. Arch lists those two as optional
  -- depends too.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtspeech/qtspeech-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "e210dee7ab0b9d240fa7058ad8a3a10b20ef9a122bfae26bfb9e9dd583235576",
  deps    = { "glibc", "gcc", "qtbase", "qtmultimedia" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6TextToSpeech.so.6"
      .. " && test -e " .. p.install_root .. "/usr/lib/qt6/plugins/texttospeech/libqtexttospeech_mock.so")
  end,
}
