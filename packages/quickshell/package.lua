return {
  name    = "quickshell",
  version = "0.3.2",
  summary = "QtQuick-based desktop shell toolkit (bars, lockscreens, widgets)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/quickshell/quickshell-0.3.2.tar.gz",
  sha256  = "3834aeea2c223dedef5158081fb2acca449b5c544caf729ff7f2eb13fa564be7",
  deps    = { "glibc", "gcc", "libstdc++", "qtbase", "qtdeclarative", "qtsvg", "qtshadertools", "qtwayland", "wayland", "libdrm", "jemalloc", "pipewire", "pam", "polkit", "glib", "mesa-drivers", "libxcb", "xcb-util" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/quickshell && test -L " .. p.install_root .. "/usr/bin/qs && test -f " .. p.install_root .. "/usr/share/applications/org.quickshell.desktop && test -f " .. p.install_root .. "/usr/share/icons/hicolor/scalable/apps/org.quickshell.svg && " .. p.install_root .. "/usr/bin/quickshell --version | grep -q 0.3.2")
  end,
}
