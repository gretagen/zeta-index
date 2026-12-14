-- egl-x11 — 1.0.6: NVIDIA's XLib/XCB EGL external platform, mirrored
-- from Arch (github.com/NVIDIA/egl-x11; same rationale as the rest of
-- the EGL set).
--
-- deps from upstream .PKGINFO: eglexternalplatform, glibc, libdrm,
-- libx11, libxcb, mesa — Arch names mapped to zeta (libx11 → libX11,
-- mesa → mesa-drivers).
--
-- License: MIT.

return {
  name         = "egl-x11",
  version      = "1.0.6",
  summary      = "NVIDIA EGL X11/XCB external platform library (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/egl-x11-1.0.6-1-x86_64.pkg.tar.zst",
  sha256       = "6baee009ba368501f52cdc48fbf9c45f9c8239d967cd41c2b225f2a7243f4efd",
  deps         = { "eglexternalplatform", "glibc", "libdrm", "libX11", "libxcb", "mesa-drivers" },
  archive      = { strip = 1 },
  test         = function(p)
    local r = p.install_root
    p:run("test -e " .. r .. "/usr/lib/libnvidia-egl-xlib.so.1")
    p:run("test -e " .. r .. "/usr/lib/libnvidia-egl-xcb.so.1")
  end,
}
