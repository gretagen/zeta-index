-- systemd-boot-cachyos-signed: systemd-boot signed with the CachyOS
-- Secure Boot key, mirrored from the CachyOS repo (same rolling-purge
-- hazard as the EAC kernel packages: a dead URL answers with an HTML
-- welcome page and a sha256 "mismatch"). Ships libalpm hooks for
-- pacman-managed updates; those are inert here (no pacman), the
-- signed EFI binary is the payload that matters.
--
-- Upstream .PKGINFO pins systemd=263-2 (their systemd version); zeta
-- deps are name-only, and the signed .efi does not link against
-- systemd at all.

return {
  name    = "systemd-boot-cachyos-signed",
  version = "263_2-1",
  summary = "systemd-boot signed with the CachyOS Secure Boot key (EAC sidecar only)",
  url     = "https://mirror.cachyos.org/repo/x86_64/cachyos/systemd-boot-cachyos-signed-263_2-1-x86_64.pkg.tar.zst",
  sha256  = "c1278bd6b205e8b827b5db6f2b15a683c4efc4e1219461e5c7e9644f7d89fe2d",
  deps    = { "systemd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed"
      .. " && test -s " .. p.install_root .. "/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed")
  end,
}
