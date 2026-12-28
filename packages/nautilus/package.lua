return {
  name    = "nautilus",
  version = "51.2-1",
  summary = "The GNOME file manager (Arch binary)",
  -- Closure-driven deps: everything nautilus actually NEEDEDs plus the
  -- helpers it invokes. localsearch and gexiv2 are deliberately absent:
  -- nautilus does not link them (verified via readelf/strings), the
  -- search daemon drags a seven-package multimedia chain (totem-
  -- plparser, libmediainfo, ...), and search still degrades gracefully
  -- to an empty result without the daemon. glycin ships the gtk4
  -- variant in this index, so no separate glycin-gtk4 package.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/nautilus/nautilus-51.2-1-x86_64.pkg.tar.zst",
  sha256  = "ada2d2beddc5a4f716745c481d22e90d2e25d4e1268ce332df3b101ee7ccb7e6",
  deps    = { "glibc", "gcc", "glib", "gtk4", "libadwaita", "cairo", "pango",
              "gdk-pixbuf", "graphene", "glycin", "gnome-autoar",
              "gnome-desktop", "icu", "gvfs", "hicolor-icon-theme", "wayland",
              "libX11", "libdconf", "libcloudproviders", "libportal",
              "libportal-gtk4", "libnautilus-extension", "tinysparql",
              "xdg-user-dirs-gtk" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/nautilus")
    p:run("test -d " .. r .. "/usr/lib/nautilus/extensions-4")
    p:run("test -f " .. r .. "/usr/share/applications/org.gnome.Nautilus.desktop")
    -- manifest-only packages skip zeta's provide-time ELF check
    p:run("! ldd " .. r .. "/usr/bin/nautilus 2>/dev/null | grep -q 'not found'")
  end,
}
