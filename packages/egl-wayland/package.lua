-- egl-wayland — 4:1.1.24: NVIDIA's EGLStream Wayland external platform,
-- mirrored from Arch (geo.mirror.pkgbuild.com). CachyOS's copy was
-- unreachable during the build (edge block) and this package is a pure
-- upstream build of github.com/NVIDIA/egl-wayland — the soname
-- (libnvidia-egl-wayland.so.1) is what matters, not which distro built
-- it. Version carries epoch 4 upstream; vercmp skips the colon as a
-- separator so "4:1.1.24" orders correctly against any future plain
-- "1.x" entry.
--
-- Part of the EGL platform set nvidia-utils declares as runtime deps:
-- libEGL_nvidia dlopens these to create surfaces on Wayland/GBM/X11.
-- Without them EGL on the NVIDIA driver fails surface creation.
--
-- deps from upstream .PKGINFO: eglexternalplatform (the interface
-- headers/pc, mirrored alongside), glibc, libdrm, wayland — all mapped
-- to zeta names as-is.
--
-- License: MIT.

return {
  name         = "egl-wayland",
  version      = "4:1.1.24",
  summary      = "NVIDIA EGL Wayland external platform library (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/egl-wayland-4:1.1.24-1-x86_64.pkg.tar.zst",
  sha256       = "9d5b5afd7d6563c15903ea69f42dba989c46d2c16343c7990f022b3be9d6b046",
  deps         = { "eglexternalplatform", "glibc", "libdrm", "wayland" },
  archive      = { strip = 1 },
  test         = function(p)
    local r = p.install_root
    p:run("test -e " .. r .. "/usr/lib/libnvidia-egl-wayland.so.1")
    p:run("test -f " .. r .. "/usr/share/pkgconfig/wayland-eglstream.pc")
  end,
}
