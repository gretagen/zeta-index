return {
  name    = "qtsvg",
  version = "6.12.1-1",
  summary = "Qt 6 SVG libraries",
  -- Was a 6.8.2 source build. Qt versions its private API symbols
  -- (Qt_6_PRIVATE_API) and 6.12 renamed QObjectPrivate's constructor,
  -- so libQt6Svg.so.6 built against 6.8 no longer resolved against the
  -- 6.12 qtbase: plasmashell died with "undefined symbol:
  -- _ZN14QObjectPrivateC2Ei". Public API stays compatible across 6.x,
  -- private API does not, so every module has to come from the same Qt
  -- snapshot as qtbase. Arch's qt6-svg 6.12.1, and it installs its
  -- imageformat and iconengine plugins into usr/lib/qt6/plugins, which
  -- is where Qt actually looks.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtsvg/qtsvg-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "6068f56da2427dbcc77e5f97d3901780df5170c5255ce3af19868b4fa3b75e1d",
  deps    = { "glibc", "gcc", "qtbase", "libz" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Svg.so.6"
      .. " && test -e " .. p.install_root .. "/usr/lib/qt6/plugins/imageformats/libqsvg.so")
  end,
}
