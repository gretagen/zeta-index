return {
  name    = "ayatana-ido",
  version = "0.10.4-1",
  summary = "Ayatana indicator IDO library (Arch binary)",
  -- Provides libayatana-ido3-0.4.so.0, the second library LocalSend's
  -- tray plugin links. The Arch package is called ayatana-ido; there is
  -- no libayatana-ido repository upstream under that name.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/ayatana-ido/ayatana-ido-0.10.4-1-x86_64.pkg.tar.zst",
  sha256  = "394bf0a6c90cfaaa8e1ea5b4545637a1c70765b8a0036f69224242206832b6c7",
  deps    = { "cairo", "gdk-pixbuf", "glib", "glibc", "gtk3", "pango" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libayatana-ido3-0.4.so.0")
  end,
}
