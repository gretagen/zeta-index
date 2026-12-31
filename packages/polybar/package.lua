return {
  name    = "polybar",
  version = "3.7.2",
  summary = "Highly customizable status bar for X11 window managers",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/polybar/polybar-3.7.2.tar.gz",
  sha256  = "2b2f745bac2b451683c3b5a823031ead595433475165005f79703fce3073acbd",
  deps    = { "glibc", "gcc", "libuv", "cairo", "libxcb", "xcb-util-image", "xcb-util-wm", "xcb-util-cursor", "xcb-util-xrm", "alsa-lib", "pulseaudio", "libmpdclient", "libnl", "curl", "freetype" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/polybar && test -x " .. p.install_root .. "/usr/bin/polybar-msg && test -f " .. p.install_root .. "/etc/polybar/config.ini")
  end,
}
