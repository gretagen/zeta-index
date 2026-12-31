-- egl-wayland2 — 1.0.2: second-generation NVIDIA EGLStream Wayland
-- external platform (github.com/NVIDIA/egl-wayland2), mirrored from
-- Arch. Distinct library from egl-wayland (libnvidia-egl-wayland2);
-- nvidia-utils declares both as runtime deps so the driver can speak
-- either protocol generation depending on the compositor.
--
-- deps from upstream .PKGINFO: eglexternalplatform, mesa, glibc, libdrm,
-- wayland — mesa → mesa-drivers in zeta names.
--
-- License: MIT.

return {
  name         = "egl-wayland2",
  version      = "1.0.2",
  summary      = "NVIDIA EGL Wayland external platform v2 library (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/egl-wayland2-1.0.2-1-x86_64.pkg.tar.zst",
  sha256       = "a891ac3f6c459185a54d463b87fc8924600893fd78d08b6e8bcd4a6b778c8d01",
  deps         = { "eglexternalplatform", "mesa-drivers", "glibc", "libdrm", "wayland" },
  archive      = { strip = 1 },
  test         = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libnvidia-egl-wayland2.so.1")
  end,
}
