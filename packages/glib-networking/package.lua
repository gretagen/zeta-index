return {
  name    = "glib-networking",
  version = "2.90.1",
  summary = "Network TLS support for GLib (gnutls backend)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/glib-networking/glib-networking-2.90.1.tar.gz",
  sha256  = "d7922a928fa97379cc84d5bf9c8a469e9b26497be1b6347284c49c02e9dc4730",
  -- gsettings-desktop-schemas is stated rather than derived: libgiognomeproxy.so,
  -- which this payload ships unconditionally, calls
  -- g_settings_new("org.gnome.system.proxy") the first time a GIO socket client
  -- resolves a proxy. That schema lives only in gsettings-desktop-schemas, and
  -- g_settings_new aborts the process when a schema is missing, so without it
  -- every GIO connect dies with "Settings schema 'org.gnome.system.proxy' is
  -- not installed". Not visible to closure.verify because nothing NEEDEDs a
  -- GIO module -- they are dlopened on demand.
  deps    = { "glibc", "glib", "gnutls", "gsettings-desktop-schemas", "libproxy" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/gio/modules/libgiognutls.so && test -e " .. p.install_root .. "/usr/lib/gio/modules/libgiolibproxy.so && test -x " .. p.install_root .. "/usr/libexec/glib-pacrunner")
  end,
}
