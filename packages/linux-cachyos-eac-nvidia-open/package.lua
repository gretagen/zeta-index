-- linux-cachyos-eac-nvidia-open — 7.3.9-1: signed prebuilt open NVIDIA
-- kernel modules for the CachyOS EAC kernel, mirrored from the CachyOS
-- repo.
--
-- Why this package exists: the EAC kernel cannot use DKMS (no headers at
-- /usr/lib/modules/7.3.9-1-cachyos-eac/build, and module.sig_enforce=1
-- refuses unsigned modules). CachyOS builds and signs these modules with
-- sbsigntools against their kernel key — the same reason
-- linux-cachyos-eac itself is mirrored rather than rebuilt. This is the
-- only way the RTX 5060 gets a driver on the kernel Fortnite runs on.
--
-- Same mirror pattern as linux-cachyos-eac: direct url, no constructs
-- tarball, and the same rolling-purge hazard (a dead URL answers with an
-- HTML welcome page and a sha256 "mismatch"). Lockstep versions: upstream
-- .PKGINFO pins nvidia-utils=620.85.02 exactly and
-- linux-cachyos-eac=7.3.9-1 — when either side bumps, bump this package
-- in the same commit or modules and userspace will refuse to match.
-- Upstream declares conflict with NVIDIA-MODULE (nvidia-open-dkms
-- provides it), but the two never share paths: this ships
-- extramodules/ under the EAC kernel only, dkms ships /usr/src and
-- builds for the *-gen kernels — zeta has no conflicts field and the
-- coexistence is intentional.
--
-- deps: stated from upstream .PKGINFO (linux-cachyos-eac, nvidia-utils,
-- libglvnd) — kernel, userspace, and the GL dispatch the modules
-- register with. No NEEDED closure applies: payload is .ko.zst only.
--
-- License: MIT AND GPL-2.0-only (NVIDIA open kernel modules).

return {
  name         = "linux-cachyos-eac-nvidia-open",
  version      = "7.3.9-1",
  summary      = "Signed open NVIDIA kernel modules for the CachyOS EAC kernel (CachyOS mirror)",
  url          = "https://mirror.cachyos.org/repo/x86_64/cachyos/linux-cachyos-eac-nvidia-open-7.3.9-1-x86_64.pkg.tar.zst",
  sha256       = "77191a40249fa4d0441076c9fc9aa922f7fc0daba7f2553ccb65c5f2199e494c",
  deps         = { "linux-cachyos-eac", "nvidia-utils", "libglvnd" },
  archive      = { strip = 1 },
  -- The five modules the driver needs: nvidia (core), nvidia-modeset,
  -- nvidia-drm (KMS), nvidia-uvm (compute), nvidia-peermem. They live
  -- in extramodules/ (CachyOS's layout for add-on modules), not the
  -- kernel's own kernel/ dir. All five must exist or the driver
  -- partially binds and games fall over.
  test         = function(p)
    local m = p.install_root .. "/usr/lib/modules/7.3.9-1-cachyos-eac/extramodules"
    p:run("test -f " .. m .. "/nvidia.ko.zst")
    p:run("test -f " .. m .. "/nvidia-modeset.ko.zst")
    p:run("test -f " .. m .. "/nvidia-drm.ko.zst")
    p:run("test -f " .. m .. "/nvidia-uvm.ko.zst")
    p:run("test -f " .. m .. "/nvidia-peermem.ko.zst")
  end,
}
