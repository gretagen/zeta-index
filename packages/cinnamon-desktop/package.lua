return {
  name    = "cinnamon-desktop",
  version = "6.8.4",
  summary = "Common library for Cinnamon modules (cinnamon-desktop)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/cinnamon-desktop/cinnamon-desktop-6.8.4.tar.gz",
  sha256  = "bdf64996d8a59dd1052f21170bc9e28cb34c06455296b996086e7f66651e728e",
  deps    = { "cairo", "libdconf", "gdk-pixbuf", "glib", "glibc", "gtk3", "gcc", "pulseaudio", "libseccomp", "libX11", "libXkbfile", "systemd-libs" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libcinnamon-desktop.so* | grep -q . && ls " .. p.install_root .. "/usr/lib/pkgconfig/ | grep -q cinnamon-desktop")
  end,
}
