return {
  name    = "umbriel",
  version = "1.1.0",
  summary = "A Wayland compositor built on wlroots",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/umbriel/umbriel-1.1.0.tar.gz",
  sha256  = "c36ac5ad330fdc9e9374e5d6f8c9c3dd8da72bd3082f9f9171ff8a72914fc6f9",
  deps    = { "glibc", "gcc", "libstdc++", "wlroots", "wayland", "xkbcommon", "libinput", "libei", "systemd-libs", "libdrm", "pixman", "libdisplay-info", "cairo", "pango", "libxcb", "xcb-util", "xcb-util-wm", "libglvnd", "egl", "mesa-drivers", "jemalloc", "lcms2" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/umbriel && test -x " .. p.install_root .. "/usr/bin/start-umbriel && test -f " .. p.install_root .. "/usr/share/wayland-sessions/umbriel.desktop && test -f " .. p.install_root .. "/usr/share/umbriel/config.toml && ! test -e " .. p.install_root .. "/usr/lib/systemd/user/umbriel.service && ! test -e " .. p.install_root .. "/usr/lib/dinit.d/user/umbriel && " .. p.install_root .. "/usr/bin/umbriel --version | grep -q 1.1.0")
  end,
}
