return {
  name    = "qtwayland",
  version = "6.12.1-1",
  summary = "Qt 6 Wayland compositor libraries and shell plugins",
  -- Was a 6.8.2 source build, moved to Arch's qt6-wayland 6.12.1. Two
  -- things came with the move. The 6.8 build put its QPA plugins
  -- (libqwayland-generic, libqwayland-egl) in usr/plugins/platforms,
  -- which Qt never searches, and what it did put there resolved against
  -- a 6.8 private ABI that qtbase 6.12 no longer exports. In Arch's
  -- current split the Wayland client and the libqwayland.so platform
  -- plugin live in qt6-base (hence qtbase), and this package carries
  -- the compositor libraries plus the shell and decoration plugins.
  -- The decoration plugin links libQt6Svg, so qtsvg stays a dep.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtwayland/qtwayland-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "bc6f7ab4ca3dde93b09ddb81dbf1f8d20f6f2820814d0edc0798b1afb4d14d39",
  deps    = { "glibc", "libglvnd", "gcc", "xkbcommon", "qtbase",
              "qtdeclarative", "qtsvg", "wayland" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6WaylandCompositor.so.6"
      .. " && test -e " .. p.install_root .. "/usr/lib/qt6/plugins/wayland-shell-integration/libxdg-shell.so")
  end,
}
