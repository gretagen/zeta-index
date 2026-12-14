-- egl-gbm — 1.1.4: NVIDIA's GBM EGL external platform, mirrored from
-- Arch (same rationale as egl-wayland: pure upstream build of
-- github.com/NVIDIA/egl-gbm, unreachable CachyOS copy irrelevant).
--
-- deps from upstream .PKGINFO: eglexternalplatform, glibc, mesa, libdrm.
-- Arch's "mesa" maps to zeta's mesa-drivers (the package that ships
-- libgbm.so.1 the platform integrates with).
--
-- License: MIT.

return {
  name         = "egl-gbm",
  version      = "1.1.4",
  summary      = "NVIDIA EGL GBM external platform library (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/egl-gbm-1.1.4-1-x86_64.pkg.tar.zst",
  sha256       = "a05b572db0397e79e757d8177fd015016e78c7afc7f9c2e3631bc61ca38479e9",
  deps         = { "eglexternalplatform", "glibc", "mesa-drivers", "libdrm" },
  archive      = { strip = 1 },
  test         = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libnvidia-egl-gbm.so.1")
  end,
}
