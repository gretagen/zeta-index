-- nvidia-settings — 620.85.02: NVIDIA driver settings GUI, mirrored from
-- Arch. Replaces the stale 615.78.08 construct — version matches the
-- nvidia-utils mirror exactly (same upstream driver release; the tool
-- talks to the driver's NVML/XNVCtrl and drift causes odd panel
-- behaviour).
--
-- deps from upstream .PKGINFO: jansson, gtk3, libxv, libvdpau,
-- nvidia-utils. libxv is a new index entry mirrored alongside; the rest
-- already exist.
--
-- License: NVIDIA license (LicenseRef-proprietary).

return {
  name         = "nvidia-settings",
  version      = "620.85.02",
  summary      = "NVIDIA driver settings tool (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/nvidia-settings-620.85.02-1-x86_64.pkg.tar.zst",
  sha256       = "4a77a6b20a112dad6fad1eb56de4cc67b285be9f5ac23c446a583d54d5537657",
  deps         = { "jansson", "gtk3", "libxv", "libvdpau", "nvidia-utils" },
  archive      = { strip = 1 },
  test         = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/nvidia-settings")
    p:run("test -e " .. r .. "/usr/lib/libnvidia-gtk3.so.620.85.02")
  end,
}
