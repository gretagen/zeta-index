return {
  name    = "niri",
  version = "26.04",
  summary = "Scrollable-tiling Wayland compositor",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/niri/niri-26.04.tar.gz",
  sha256  = "cce2f0f8ae5c2a50dbb5582b97026fb1f060751da8b632564ef86472b7fda877",
  deps    = { "glibc", "gcc", "wayland", "xkbcommon", "libinput", "systemd-libs", "seatd", "libdisplay-info", "libdrm", "mesa-drivers", "libglvnd", "pipewire", "dbus", "pango", "cairo" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/niri && test -x " .. p.install_root .. "/usr/bin/niri-session && test -f " .. p.install_root .. "/usr/share/wayland-sessions/niri.desktop && test -f " .. p.install_root .. "/usr/share/xdg-desktop-portal/niri-portals.conf && " .. p.install_root .. "/usr/bin/niri --version | grep -q 'niri 26.04' && ! test -e " .. p.install_root .. "/usr/lib/systemd/user/niri.service")
  end,
}
