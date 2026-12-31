return {
  name    = "qtmultimedia-ffmpeg",
  version = "6.12.1-1",
  summary = "Qt 6 multimedia ffmpeg playback plugin",
  -- Arch's qt6-multimedia-ffmpeg, the backend half of the qt6-multimedia
  -- split. Arch ties the two together with a virtual qt6-multimedia-backend
  -- provide, which this index cannot express: deps.resolve walks both
  -- directions and aborts on a cycle, so the edge runs one way only,
  -- qtmultimedia declares this package and this package does not declare
  -- qtmultimedia. The plugin lives in QtMultimedia's own plugin directory
  -- and can only be loaded by it, so the missing edge costs nothing at
  -- runtime, but a rebuild of this payload would need it added back once
  -- the index grows virtual provides.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtmultimedia-ffmpeg/qtmultimedia-ffmpeg-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "8f39160bf30d46f56caeea3a67eeb61592d7f85e55669d648c751f8c3018b6a7",
  deps    = { "glibc", "gcc", "ffmpeg", "libglvnd", "libva", "libX11",
              "libXext", "libXrandr", "qtbase", "qtdeclarative" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/qt6/plugins/multimedia/libffmpegmediaplugin.so")
  end,
}
