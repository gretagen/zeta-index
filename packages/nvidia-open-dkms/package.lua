-- nvidia-open-dkms — 620.85.02: open NVIDIA kernel module SOURCE for
-- DKMS, mirrored from Arch. This is what makes the RTX 5060 work on the
-- two *-gen desktop kernels (6.18.10-gen, 7.4.0-rc5-gen — both have
-- /usr/lib/modules/*/build trees); the EAC kernel is covered separately
-- by linux-cachyos-eac-nvidia-open because DKMS cannot build or sign
-- there.
--
-- Version pairs with nvidia-utils=620.85.02 (upstream pin, stated
-- below) — bump both together. Upstream conflicts with NVIDIA-MODULE
-- (which linux-cachyos-eac-nvidia-open provides), but the two coexist
-- by design here: this package only ships /usr/src/nvidia-620.85.02 and
-- dkms builds per-kernel, never touching the EAC extramodules path.
-- zeta has no conflicts field; the coexistence is intentional and
-- documented in linux-cachyos-eac-nvidia-open's comment too.
--
-- deps: dkms (the build framework), nvidia-utils=620.85.02 (upstream's
-- exact pin — satisfied by our mirror), gcc-minimal (dkms compiles the
-- module against the kernel tree; the old zeta nvidia-dkms stated the
-- same). linux-headers is deliberately NOT stated: the -gen kernels
-- already carry their own build trees and the index's linux-headers is
-- a stale 7.1.10-gen artifact that would pull the wrong tree.
--
-- License: MIT AND GPL-2.0-only (NVIDIA open kernel modules).

return {
  name         = "nvidia-open-dkms",
  version      = "620.85.02",
  summary      = "Open NVIDIA kernel module source for DKMS (Arch mirror)",
  url          = "https://geo.mirror.pkgbuild.com/extra/os/x86_64/nvidia-open-dkms-620.85.02-1-x86_64.pkg.tar.zst",
  sha256       = "e70c257c8121cef90fc97e155bffc73ac031597cc75157224b31b0f7c70523ef",
  deps         = { "dkms", "nvidia-utils", "gcc-minimal" },
  archive      = { strip = 1 },
  -- dkms.conf is what dkms reads to build; kernel-open/ is the open
  -- module source tree; PACKAGE_NAME must say nvidia (what dkms
  -- registers) and the version inside must match pkgver so dkms builds
  -- the right tree against each kernel.
  test         = function(p)
    local s = p.install_root .. "/usr/src/nvidia-620.85.02"
    p:run("test -f " .. s .. "/dkms.conf")
    p:run("grep -q 'PACKAGE_NAME=\"nvidia\"' " .. s .. "/dkms.conf")
    p:run("grep -q 'PACKAGE_VERSION=\"620.85.02\"' " .. s .. "/dkms.conf")
    p:run("test -f " .. s .. "/kernel-open/Makefile")
  end,
}
