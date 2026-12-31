return {
  name    = "libsciter",
  version = "4.4.8.23",
  summary = "Sciter GUI runtime for rustdesk (proprietary)",
  -- Payload lives in zeta-providence rather than constructs: sciter's
  -- binary is not open source (only its script layer is source-
  -- available), and the hunfree gate keys off the zeta-<name> segment
  -- in the URL, so a providence URL keeps it gated no matter whether
  -- the bytes ride in the repo or on a release. Under 100 MB, so it
  -- rides in the repo like discord and telegram-desktop; libreoffice's
  -- 299 MB payload still needs the large-artifacts release.
  --
  -- rustdesk's src/ui.rs hardcodes /usr/share/rustdesk/libsciter-gtk.so
  -- and swallows set_library's error, so without this file the binary
  -- builds and runs but the GUI panics at rust-sciter's loader.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-providence/refs/heads/main/libsciter/libsciter-4.4.8.23.tar.gz",
  sha256  = "2414bee96ea35601c5848f99ac22799561a8b3663ef149895d984f567434d06f",
  deps    = { "glibc", "gcc", "gtk3", "gdk-pixbuf", "cairo", "pango", "glib" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/rustdesk/libsciter-gtk.so"
      .. " && ldd " .. p.install_root .. "/usr/share/rustdesk/libsciter-gtk.so | grep -q libgtk-3")
  end,
}
