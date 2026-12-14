return {
  name    = "gtk4-layer-shell",
  version = "1.3.0",
  summary = "GTK4 Wayland layer-shell and session-lock bindings",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gtk4-layer-shell/gtk4-layer-shell-1.3.0.tar.gz",
  sha256  = "ce0744c1e933172538e9e3008b1911949c601c203f3ede3a618d3eafbda01fcc",
  deps    = { "glibc", "glib", "gtk4", "wayland" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libgtk4-layer-shell.so && test -f " .. p.install_root .. "/usr/lib/libgtk4-layer-shell.so.0 && test -f " .. p.install_root .. "/usr/lib/liblayer-shell-preload.so && test -f " .. p.install_root .. "/usr/lib/pkgconfig/gtk4-layer-shell-0.pc && test -f " .. p.install_root .. "/usr/share/vala/vapi/gtk4-layer-shell-0.vapi && test -f " .. p.install_root .. "/usr/include/gtk4-layer-shell/gtk4-layer-shell.h && test -f " .. p.install_root .. "/usr/lib/girepository-1.0/Gtk4LayerShell-1.0.typelib && grep -q 'Version: 1.3.0' " .. p.install_root .. "/usr/lib/pkgconfig/gtk4-layer-shell-0.pc && grep -q 'namespace GtkLayerShell' " .. p.install_root .. "/usr/share/vala/vapi/gtk4-layer-shell-0.vapi")
  end,
}
