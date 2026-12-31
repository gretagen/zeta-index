-- nvidia-utils — 620.85.02: NVIDIA userspace, mirrored from the CachyOS
-- repo instead of the old source-built 620.70.06 construct.
--
-- Why mirror: the version must stay in lockstep with the kernel module
-- packages (linux-cachyos-eac-nvidia-open pins nvidia-utils=620.85.02
-- exactly), and CachyOS already builds the coherent set. Same pattern as
-- linux-cachyos-eac: url points straight at the mirror, no recipe, no
-- constructs tarball, sha256 pins the upstream bytes.
--
-- What replaced the old split (nvidia-firmware, nvidia-gpucomp, ...):
-- this single package carries firmware (usr/lib/firmware/nvidia/
-- 620.85.02/), the GL/EGL/GLES/Vulkan vendor libs, nvidia-smi, the Xorg
-- driver, and modprobe.d/nvidia-utils.conf which blacklists nouveau so
-- the proprietary module can bind the GPU without a fight. The old
-- constructs tarball for 620.70.06 is removed from the repo.
--
-- deps: stated from the payload's actual NEEDED (readelf): libX11 and
-- libXext are linked by libGLX_nvidia; glibc covers pthread/rt/dl/m.
-- libglvnd and the four egl-* platform libs are upstream's declared
-- runtime deps (libEGL_nvidia dlopens the platforms, glvnd dispatches)
-- — the egl-* are new index entries mirrored alongside this package.
-- vulkan-loader is deliberately not stated: nothing here links it, and
-- every vulkan consumer in the index already pulls it.
--
-- License: NVIDIA driver userspace (LicenseRef-proprietary components).

return {
  name         = "nvidia-utils",
  version      = "620.85.02",
  summary      = "NVIDIA driver userspace (CachyOS mirror: GL/EGL/Vulkan libs, firmware, tools)",
  url          = "https://mirror.cachyos.org/repo/x86_64/cachyos/nvidia-utils-620.85.02-1-x86_64.pkg.tar.zst",
  sha256       = "f56addc4343406c2750da62d3de7cde296f33ac661117c5988bccfe86f9dda80",
  deps         = { "glibc", "libX11", "libXext", "libglvnd", "egl-wayland", "egl-wayland2", "egl-gbm", "egl-x11" },
  archive      = { strip = 1 },
  -- The greps pin the properties other packages and the boot rely on:
  -- nvidia-smi is the operator tool, the ICD json is what vulkan-loader
  -- discovers, the blacklist is what keeps nouveau off the GPU once
  -- modules exist, and the versioned firmware dir must match pkgver
  -- (the driver requests firmware from nvidia/620.85.02/).
  test         = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/nvidia-smi")
    p:run("test -e " .. r .. "/usr/lib/libGLX_nvidia.so.0")
    p:run("test -e " .. r .. "/usr/lib/libEGL_nvidia.so.0")
    p:run("test -f " .. r .. "/usr/share/vulkan/icd.d/nvidia_icd.json")
    p:run("grep -q 'blacklist nouveau' " .. r .. "/usr/lib/modprobe.d/nvidia-utils.conf")
    p:run("test -d " .. r .. "/usr/lib/firmware/nvidia/620.85.02")
    p:run(r .. "/usr/bin/nvidia-smi --help >/dev/null 2>&1")
  end,
}
