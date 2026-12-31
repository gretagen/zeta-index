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
  -- libayatana-indicator and ayatana-ido are the two libraries
  -- libtray_manager_plugin.so links and which no other package shipped;
  -- they are declared directly because localsend_app itself fails to
  -- load without them, not just the tray plugin.
  deps    = { "glibc", "gcc", "gtk3", "gdk-pixbuf", "glib", "cairo", "pango",
              "harfbuzz", "fontconfig", "libepoxy", "at-spi2-core",
              "libdbusmenu-glib", "libayatana-appindicator",
              "libayatana-indicator", "ayatana-ido", "openjdk" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/opt/localsend_app/localsend_app"
      .. " && test -f " .. p.install_root .. "/usr/share/applications/org.localsend.localsend_app.desktop"
      .. " && test -f " .. p.install_root .. "/usr/share/icons/hicolor/256x256/apps/localsend_app.png"
      .. " && test -L " .. p.install_root .. "/usr/bin/localsend_app")
  end,
  -- Upstream's deb postinst does ln -s /opt/localsend_app/localsend_app
  -- /usr/bin/localsend_app; zeta never runs deb maintainer scripts, so the
  -- desktop entry's bare Exec=localsend_app would find nothing without this.
  install = function(p)
    p:run("mkdir -p " .. p.install_root .. "/usr/bin"
      .. " && ln -sf /opt/localsend_app/localsend_app " .. p.install_root .. "/usr/bin/localsend_app"
      .. " && chmod +x " .. p.install_root .. "/opt/localsend_app/localsend_app")
  end,
}
