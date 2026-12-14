return {
  name    = "libkscreen",
  version = "6.3.6-2",
  summary = "KDE: KDE's screen management software",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libkscreen/libkscreen-6.3.6-2.tar.gz",
  sha256  = "bffa31ae666fd0fba4e4e01fd43219501f5f608b1d461df55aa93c1a1d84e3fd",
  deps    = { "glibc", "qtbase", "gcc", "qtwayland", "plasma-wayland-protocols", "wayland" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("find " .. p.install_root .. "/usr -type f | grep -q .")
  end,
}
