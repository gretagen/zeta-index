return {
  name    = "qtbase",
  version = "6.12.1-2",
  summary = "Qt 6 base libraries (Core, Gui, Widgets, Network, …) (Arch binary)",
  -- Was a source build at 6.8.2-4. qutebrowser's PyQt6 chain needs Qt
  -- 6.12: Arch never paired python3.14 with Qt 6.8, so no cp314 PyQt6
  -- exists that targets the old stack, and a binary built against 6.12
  -- cannot load on 6.8 (undefined symbols at dlopen). Qt keeps binary
  -- compatibility across 6.x, so the Plasma/KDE packages installed here
  -- built on 6.8 keep running on these libs. Arch's qt6-base, under the
  -- index's qtbase name.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtbase/qtbase-6.12.1-2-x86_64.pkg.tar.zst",
  sha256  = "37613eb9ac53b56120da031f1918d73195f2a55f3520301e0b319729328b2eb4",
  -- libQt6Core, libQt6Network and the TLS plugin link libcrypto.so.4 and
  -- libssl.so.4, sonames only openssl4 ships. openssl here is the 3.x
  -- construct (libssl.so.3), so declaring it left the 4.x sonames with
  -- no provider on a fresh machine: the loader died on libQt6Core with
  -- "libcrypto.so.4: cannot open shared object file", the same failure
  -- liburing had before it was added to this list.
  deps    = { "glibc", "at-spi2-core", "brotli", "cairo", "dbus", "double-conversion",
              "egl", "fontconfig", "freetype", "gdk-pixbuf", "gcc", "glib", "gtk3",
              "harfbuzz", "icu", "krb5", "libICE", "libSM", "libX11", "libb2",
              "libcups", "libdrm", "libglvnd", "libinput", "libjpeg-turbo", "libmd",
              "libmtdev", "libpng", "libproxy", "liburing", "libxcb",
              "libxkbcommon-x11", "libz", "libzstd", "md4c", "mesa-drivers",
              "openssl4", "pango", "pcre2", "shared-mime-info", "sqlite",
              "systemd-libs", "tslib", "wayland", "xcb-util-cursor",
              "xcb-util-image", "xcb-util-keysyms", "xcb-util-renderutil",
              "xcb-util-wm", "xdg-utils", "xkbcommon", "zstd", "vulkan-loader" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Core.so.6 && test -e " .. p.install_root .. "/usr/lib/libQt6Gui.so.6 && grep -q 'QT_FEATURE_vulkan 1' " .. p.install_root .. "/usr/include/QtGui/qtgui-config.h && test -f " .. p.install_root .. "/usr/include/QtGui/QVulkanInstance")
  end,
}
