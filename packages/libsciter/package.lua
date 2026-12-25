return {
  name    = "libsciter",
  version = "4.4.8.23",
  summary = "Sciter GUI runtime for rustdesk (proprietary)",
  -- Payload lives on providence rather than constructs: sciter's binary
  -- is not open source (only its script layer is source-available), and
  -- the hunfree gate keys off zeta-providence URLs, which is where
  -- proprietary constructs are supposed to sit. Until the file is
  -- uploaded this manifest 404s, the same state libreoffice is in.
  --
  -- rustdesk's src/ui.rs hardcodes /usr/share/rustdesk/libsciter-gtk.so
  -- and swallows set_library's error, so without this file the binary
  -- builds and runs but the GUI panics at rust-sciter's loader.
  url     = "https://github.com/gretagen/zeta-providence/releases/download/large-artifacts/libsciter-4.4.8.23.tar.gz",
  sha256  = "2414bee96ea35601c5848f99ac22799561a8b3663ef149895d984f567434d06f",
  deps    = { "glibc", "gcc", "gtk3", "gdk-pixbuf", "cairo", "pango", "glib" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/rustdesk/libsciter-gtk.so"
      .. " && ldd " .. p.install_root .. "/usr/share/rustdesk/libsciter-gtk.so | grep -q libgtk-3")
  end,
}
