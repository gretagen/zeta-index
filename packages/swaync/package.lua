return {
  name    = "swaync",
  version = "0.12.7",
  summary = "GTK4 notification daemon for Sway and other wlroots compositors",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/swaync/swaync-0.12.7.tar.gz",
  sha256  = "ec45408693e4a272ae44a1301010a8d8419dc3473c1292319c296c654a0ed939",
  deps    = { "glibc", "glib", "gtk4", "libadwaita", "libjson-glib", "wayland", "pulseaudio", "libgee", "gtk4-layer-shell" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/swaync && test -x " .. p.install_root .. "/usr/bin/swaync-client && " .. p.install_root .. "/usr/bin/swaync --version >/dev/null && " .. p.install_root .. "/usr/bin/swaync --version | grep -q '0.12.7' && test -f " .. p.install_root .. "/usr/share/man/man1/swaync.1 && test -f " .. p.install_root .. "/usr/share/man/man5/swaync.5 && test -f " .. p.install_root .. "/usr/share/man/man1/swaync-client.1 && test -f " .. p.install_root .. "/usr/share/glib-2.0/schemas/org.erikreider.swaync.gschema.xml && test -f " .. p.install_root .. "/usr/share/dbus-1/services/org.erikreider.swaync.service && test -f " .. p.install_root .. "/etc/xdg/swaync/config.json && ! test -e " .. p.install_root .. "/usr/lib/systemd/user/swaync.service")
  end,
}
