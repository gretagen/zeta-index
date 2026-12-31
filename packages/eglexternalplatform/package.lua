-- eglexternalplatform — 1.2.1: NVIDIA EGL External Platform interface
-- (headers + pkgconfig only, no shared object), mirrored from Arch.
-- Every egl-* platform package declares it as a dep — it is the
-- interface the platforms implement and the .pc file other builds
-- resolve.
--
-- deps from upstream .PKGINFO: libegl. Arch's libegl is satisfied by
-- libglvnd (the vendor-neutral dispatch that ships libEGL.so.1); zeta's
-- own "egl" package is only a pkgconfig stub, so libglvnd is the
-- correct stated dep for the runtime library.
--
-- License: NVIDIA MIT-style (interface headers).

return {
  name         = "eglexternalplatform",
  version      = "1.2.1",
  summary      = "NVIDIA EGL External Platform interface headers (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/eglexternalplatform-1.2.1-1-any.pkg.tar.zst",
  sha256       = "70dc6d52f6941b37b859eda84bbf3664dde531803a97a5c84c739283aeb64b8f",
  deps         = { "libglvnd" },
  archive      = { strip = 1 },
  test         = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/share/pkgconfig/eglexternalplatform.pc")
    p:run("test -f " .. r .. "/usr/include/EGL/eglexternalplatform.h")
  end,
}
