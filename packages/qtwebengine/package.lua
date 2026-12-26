return {
  name    = "qtwebengine",
  version = "6.140.1-1",
  summary = "Qt 6 WebEngine (Chromium) module (Arch binary)",
  -- The renderer stack qutebrowser requires; 94.9 MiB, just under
  -- constructs' 100 MiB ceiling and GitHub's raw file limit, so it
  -- rides on zeta-nemesis like the rest of this chain. Arch numbers it
  -- 6.140.x (Qt 6 + Chromium 140), not as a Qt version. minizip,
  -- nspr/nss, openh264, re2 and friends are its linked closure.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/qtwebengine/qtwebengine-6.140.1-1-x86_64.pkg.tar.zst",
  sha256  = "81e17391c414769b5c8ab06f78927c01bbcb3411917e1d57f277d908ac920a9e",
  deps    = { "glibc", "gcc", "alsa-lib", "dbus", "expat", "ffmpeg", "fontconfig",
              "freetype", "glib", "harfbuzz", "icu", "lcms2", "libglvnd",
              "libjpeg-turbo", "libpng", "libtiff", "libwebp", "libX11", "libxcb",
              "libXcomposite", "libXfixes", "xkbcommon", "libXkbfile", "libXdamage",
              "libXext", "libxml2", "libXrandr", "libxslt", "libXtst",
              "mesa-drivers", "minizip", "nspr", "nss", "openh264", "openjpeg2",
              "opus", "qtbase", "qtdeclarative", "qtpositioning", "qtwebchannel",
              "re2", "snappy", "systemd-libs", "ttf-liberation", "libz", "zstd" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WebEngineCore.so.6"
      .. " && test -x " .. p.install_root .. "/usr/lib/qt6/QtWebEngineProcess")
  end,
}
