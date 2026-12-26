return {
  name    = "localsend",
  version = "1.19.1",
  summary = "Cross-platform file sharing (LocalSend)",
  -- Upstream's own .deb, so the layout (opt/localsend_app, the desktop
  -- entry, the hicolor icons) is theirs rather than ours; zeta's deb
  -- extractor pulls data.tar and drops the debian metadata. The release
  -- also ships an AppImage and a separate CLI tarball, neither of which
  -- is needed here.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/localsend/localsend-1.19.1.deb",
  sha256  = "18b5973b332144b75470f1a28d51321da33ba698e286211226fe5278a0181ef8",
  deps    = { "glibc", "gcc", "gtk3", "gdk-pixbuf", "glib", "cairo", "pango",
              "harfbuzz", "fontconfig", "libepoxy", "at-spi2-core",
              "libdbusmenu-glib", "libayatana-appindicator", "openjdk" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/opt/localsend_app/localsend_app"
      .. " && test -f " .. p.install_root .. "/usr/share/applications/org.localsend.localsend_app.desktop"
      .. " && test -f " .. p.install_root .. "/usr/share/icons/hicolor/256x256/apps/localsend_app.png")
  end,
}
