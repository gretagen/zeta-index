return {
  name    = "krita",
  version = "6.0.5.1",
  summary = "Digital painting studio (krita)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/krita/krita-6.0.5.1.tar.xz",
  sha256  = "f6d31e9046e446639ec1743903360327843bedf192d347aa1b0f69594bafb70a",
  deps    = { "glibc", "gcc", "glib", "qtbase", "qtdeclarative", "kconfig", "kwidgetsaddons", "kcompletion", "kcoreaddons", "kguiaddons", "ki18n", "kitemviews", "kcolorscheme", "kcrash", "xkbcommon", "exiv2", "libunibreak", "libpng", "boost", "freetype", "harfbuzz", "fontconfig", "libtiff", "libXi", "xorgproto", "python", "libz", "eigen", "immer", "zug", "lager", "imath", "openexr", "tinyxml2", "yaml-cpp", "opencolorio", "lcms2", "libraw", "libkdcraw", "libmypaint", "xsimd", "quazip", "gsl", "fftw3", "giflib", "libjxl", "openjpeg2", "poppler" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/krita && test -f " .. p.install_root .. "/usr/share/applications/org.kde.krita.desktop && test -d " .. p.install_root .. "/usr/share/krita")
  end,
}
