return {
  name    = "libportal-gtk4",
  version = "0.11.0-1",
  summary = "GTK4 widgets for the libportal library (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/libportal-gtk4/libportal-gtk4-0.11.0-1-x86_64.pkg.tar.zst",
  sha256  = "d4f4af259afc5a1f155f95be06cd36a708c275f1dd5d7adcecaceec9fa913d9b",
  deps    = { "glibc", "gcc", "glib", "gtk4", "libportal" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libportal-gtk4.so.1")
    p:run("test -f " .. r .. "/usr/include/libportal-gtk4/portal-gtk4.h")
  end,
}
