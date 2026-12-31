return {
  name    = "libepoxy",
  version = "1.5.10-3",
  summary = "OpenGL/EGL function pointer resolution library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libepoxy/libepoxy-1.5.10-3.tar.gz",
  sha256  = "410f428627b44d1eca5fd594c4915ca4796c193b79ed1e22173fa523e3993887",
  deps    = { "glibc", "libglvnd", "libX11" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/pkgconfig/epoxy.pc && ls " .. p.install_root .. "/usr/lib/libepoxy.so* | grep -q . && test -f " .. p.install_root .. "/usr/include/epoxy/gl.h && PKG_CONFIG_PATH=" .. p.install_root .. "/usr/lib/pkgconfig pkg-config --exists epoxy")
  end,
}
