return {
  name    = "rustdesk",
  version = "1.5.5",
  summary = "Open-source remote desktop (rustdesk)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/rustdesk/rustdesk-1.5.5.tar.gz",
  sha256  = "13ff0b938f2472d2adf3d6ef9b6b9aedfac2cfc231a59467be943b493cf5a2c5",
  deps    = { "glibc", "gcc", "libvpx", "opus", "alsa-lib", "pulseaudio", "libyuv", "libX11", "libxcb", "libXtst", "xkbcommon", "glib", "pipewire", "libva", "libvdpau", "openssl", "libz", "aom", "gtk3", "gdk-pixbuf", "libsciter" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/rustdesk && test -f " .. p.install_root .. "/usr/share/applications/rustdesk.desktop && test -f " .. p.install_root .. "/usr/share/icons/hicolor/128x128/apps/rustdesk.png && " .. p.install_root .. "/usr/bin/rustdesk --version | grep -q 1.5.5")
  end,
}
