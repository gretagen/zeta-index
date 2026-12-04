return {
  name    = "fuzzel",
  version = "1.15.0",
  summary = "App launcher and fuzzy finder for Wayland",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fuzzel/fuzzel-1.15.0.tar.gz",
  sha256  = "b9beed7223e07772db0d39cb840be06980f0685f89267b4ce5c49f401eb3840f",
  deps    = { "glibc", "wayland", "xkbcommon", "fontconfig", "pixman", "libpng", "cairo", "fcft" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/fuzzel && " .. p.install_root .. "/usr/bin/fuzzel --version | grep -q 'fuzzel version: 1.15.0'")
  end,
}
