return {
  name    = "wezterm",
  version = "20240203.110809.5046fc22.r1021.gd3ea91de",
  summary = "GPU-accelerated terminal emulator and multiplexer (wezterm)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wezterm/wezterm-20240203.110809.5046fc22.r1021.gd3ea91de.tar.gz",
  sha256  = "7115959dda28a40e133d3facbd7a49f08e2e8dfbd3054d59efb2952afdec0e08",
  deps    = { "glibc", "gcc", "glib", "bash", "fontconfig", "libX11", "libxcb", "xkbcommon", "libxkbcommon-x11", "wayland", "xcb-util", "xcb-util-image", "openssl", "libgit2", "libssh2", "libz", "zstd", "hicolor-icon-theme" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wezterm && test -x " .. p.install_root .. "/usr/bin/wezterm-gui && test -x " .. p.install_root .. "/usr/bin/wezterm-mux-server && test -f " .. p.install_root .. "/usr/share/applications/wezterm.desktop && test -f " .. p.install_root .. "/usr/share/icons/hicolor/scalable/apps/org.wezfurlong.wezterm.svg && test -f " .. p.install_root .. "/usr/share/zsh/site-functions/_wezterm && " .. p.install_root .. "/usr/bin/wezterm --version | grep -q 20240203")
  end,
}
