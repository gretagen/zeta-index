return {
  name    = "blueman",
  version = "2.4.6",
  summary = "GTK+ Bluetooth manager",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/blueman/blueman-2.4.6.tar.gz",
  sha256  = "43fdd5d6b15209b0e9977419fc6350e96596248651637694de1ce2979e785436",
  deps    = { "glibc", "bluez", "glib", "dbus", "polkit", "gtk3", "python", "python-gobject", "python-cairo" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/blueman-applet && test -x " .. p.install_root .. "/usr/bin/blueman-manager && test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/_blueman.so && test -f " .. p.install_root .. "/usr/share/glib-2.0/schemas/gschemas.compiled && test -f " .. p.install_root .. "/usr/share/dbus-1/system-services/org.blueman.Mechanism.service && test -f " .. p.install_root .. "/usr/share/polkit-1/actions/org.blueman.policy && ! find " .. p.install_root .. " -path \"*systemd*\" -type f | grep -q . && ! find " .. p.install_root .. " -name \"*.service\" -type f -exec grep -L -F \"[D-BUS Service]\" {} + | grep -q .")
  end,
}
