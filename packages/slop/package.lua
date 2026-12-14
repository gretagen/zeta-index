return {
  name    = "slop",
  version = "7.7-2",
  summary = "Select a region of the screen with a mouse (X11), maim's selection backend",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/slop/slop-7.7-2.tar.gz",
  sha256  = "fcc6afc4bef735606841a128b5db6b65fa8d10d703db04f997c5df2ace14a44b",
  deps    = { "glibc", "gcc", "libgcc", "libstdc++", "libX11", "libXext", "libXrender", "glew", "libglvnd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/slop && test -f " .. p.install_root .. "/usr/lib/libslopy.so.7.7 && test -f " .. p.install_root .. "/usr/include/slop.hpp && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/slop --version && ! readelf -d " .. p.install_root .. "/usr/bin/slop | grep -q libicu")
  end,
}
