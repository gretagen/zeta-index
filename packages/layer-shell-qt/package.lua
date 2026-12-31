return {
  name    = "layer-shell-qt",
  version = "6.3.6-1",
  summary = "KDE: Qt component to allow applications to make use of the Wayland wl-layer-shell protocol",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/layer-shell-qt/layer-shell-qt-6.3.6-1.tar.gz",
  sha256  = "126c2a92ec730effc2ea171f9903981078290b070f26594628ac9483c228e5cc",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "wayland", "xkbcommon" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib64/libLayerShellQtInterface.so.6 && test -f " .. p.install_root .. "/usr/lib/qt6/qml/org/kde/layershell/libLayerShellQtQml.so && test -f " .. p.install_root .. "/usr/lib/qt6/plugins/wayland-shell-integration/liblayer-shell.so")
  end,
}
