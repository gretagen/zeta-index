return {
  name    = "opencolorio",
  version = "2.6.0",
  summary = "Color management framework for visual effects",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/opencolorio/opencolorio-2.6.0.tar.gz",
  sha256  = "34ad4ac5b501649c59dcc958903e4ff794055c76620340a5c0bce2cb5e47b47f",
  deps    = { "glibc", "gcc", "tinyxml2", "yaml-cpp", "lcms2", "imath", "expat" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/OpenColorIO/OpenColorTypes.h && test -f " .. p.install_root .. "/usr/lib/cmake/OpenColorIO/OpenColorIOConfig.cmake")
  end,
}
