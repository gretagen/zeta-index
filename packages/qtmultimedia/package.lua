return {
  name    = "qtmultimedia",
  version = "6.12.1-1",
  summary = "Qt 6 multimedia (audio/video) module",
  -- Was a 6.8.2 source build. Its three libraries reference about sixty
  -- Qt private symbols (QObjectPrivate, the whole QRhi renderer API,
  -- QFactoryLoader) that the 6.12 qtbase no longer exports, so anything
  -- linking it, konsole, kate, dolphin, ktexteditor, died the same way
  -- plasmashell did. Arch's qt6-multimedia 6.12.1, same snapshot as
  -- qtbase. libQt6Multimedia links libva, the QML bindings link
  -- libQt6Qml and libQt6Quick, and Arch splits the playback plugin out
  -- into qt6-multimedia-ffmpeg, which is declared here so a plain
  -- provide gets a working backend instead of the plugin the old
  -- payload dropped into usr/plugins where Qt never looks. One library
  -- in the payload, libQt6Quick3DSpatialAudio, links libQt6Quick3D and
  -- this index carries no qt6-quick3d (it would drag in openxr and
  -- qt6-quicktimeline as well), so QML spatial audio stays unloadable,
  -- the same way the Qt SQL drivers do.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtmultimedia/qtmultimedia-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "80e36912d18b6503b46f76a95c7db96d8cf4a0a363f594cd5c6e692f78fecdf9",
  deps    = { "glibc", "gcc", "pulseaudio", "pipewire", "libva", "qtbase",
              "qtdeclarative", "qtmultimedia-ffmpeg" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Multimedia.so.6"
      .. " && test -e " .. p.install_root .. "/usr/lib/qt6/qml/QtMultimedia/libquickmultimediaplugin.so")
  end,
}
