-- linux-cachyos-eac: mirrored from mirror.cachyos.org, not rebuilt --
-- the EAC kernel is pre-signed with the CachyOS EAC CA and refuses
-- unsigned modules (module.sig_enforce=1), so the artifact must come
-- from their repo verbatim.
--
-- The CachyOS repo is rolling: old versions are purged, and the server
-- answers the dead URL with an HTTP 200 HTML welcome page instead of a
-- 404. That is how a pinned sha256 "mismatches" -- the download is not
-- a .pkg.tar.zst at all (7.3.7-3 died this way; caught as a1184-byte
-- HTML document). When zeta reports a mismatch on a mirror.cachyos.org
-- package, check the served bytes before trusting either side, then
-- repin to whatever the repo listing currently carries.

return {
  name    = "linux-cachyos-eac",
  version = "7.3.9-1",
  summary = "CachyOS EAC kernel (pre-signed with CachyOS EAC CA, do not rebuild)",
  url     = "https://mirror.cachyos.org/repo/x86_64/cachyos/linux-cachyos-eac-7.3.9-1-x86_64.pkg.tar.zst",
  sha256  = "25a8218e41ae5ce4d1cd1cc3e86bec1e3da61086f111ff2e753341b940718c7b",
  deps    = { "coreutils", "kmod", "mkinitcpio" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root .. "/usr/lib/modules/7.3.9-1-cachyos-eac"
    p:run("test -s " .. r .. "/vmlinuz"
      .. " && test -f " .. r .. "/pkgbase"
      .. " && test -f " .. r .. "/modules.order"
      .. " && test -f " .. r .. "/modules.builtin"
      .. " && test -d " .. r .. "/kernel")
  end,
}
