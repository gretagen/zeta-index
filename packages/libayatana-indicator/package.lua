return {
  name    = "libayatana-indicator",
  version = "0.9.5-1",
  summary = "Ayatana application indicator library (Arch binary)",
  -- Provides libayatana-indicator3.so.7, which LocalSend's tray plugin
  -- links and which no other package in the index shipped; without it
  -- localsend_app fails to load at all. Arch's own package, same source
  -- as the libayatana-appindicator already here.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libayatana-indicator/libayatana-indicator-0.9.5-1-x86_64.pkg.tar.zst",
  sha256  = "33de4365b572e3ac03a9058019834110c7521bda2241b8e4574d34a7d20c2d8f",
  deps    = { "ayatana-ido", "gdk-pixbuf", "glib", "glibc", "gtk3" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libayatana-indicator3.so.7")
  end,
}
