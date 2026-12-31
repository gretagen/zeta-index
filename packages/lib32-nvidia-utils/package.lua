-- lib32-nvidia-utils — 620.85.02: 32-bit NVIDIA userspace, mirrored
-- from Arch multilib. Version matches nvidia-utils exactly (upstream
-- pins nvidia-utils=620.85.02) —32-bit wine/proton prefixes load these
-- GL/Vulkan libs, and a mismatch with the 64-bit driver fails at
-- NVML handshake.
--
-- deps from upstream .PKGINFO: lib32-zlib, lib32-gcc-libs,
-- lib32-libglvnd, nvidia-utils — all already in the index (the lib32
-- stack was built out for Proton).
--
-- License: NVIDIA driver userspace (LicenseRef-proprietary).

return {
  name         = "lib32-nvidia-utils",
  version      = "620.85.02",
  summary      = "32-bit NVIDIA driver userspace (Arch multilib mirror)",
  url          = "https://geo.mirror.pkgbuild.com/multilib/os/x86_64/lib32-nvidia-utils-620.85.02-1-x86_64.pkg.tar.zst",
  sha256       = "70bd5735b950acb8d0ceef46008d9ffb9758ec4c7bbecce7b21842ae968fd668",
  deps         = { "lib32-zlib", "lib32-gcc-libs", "lib32-libglvnd", "nvidia-utils" },
  archive      = { strip = 1 },
  test         = function(p)
    local r = p.install_root
    p:run("test -e " .. r .. "/usr/lib32/libGLX_nvidia.so.0")
    p:run("test -e " .. r .. "/usr/lib32/libEGL_nvidia.so.0")
  end,
}
