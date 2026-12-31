return {
  name    = "linux-cachyos-eac",
  version = "7.3.7-3",
  summary = "CachyOS EAC kernel (pre-signed with CachyOS EAC CA, do not rebuild)",
  url     = "https://mirror.cachyos.org/repo/x86_64/cachyos/linux-cachyos-eac-7.3.7-3-x86_64.pkg.tar.zst",
  sha256  = "1f016955f3064d6d2e8bc29260feb6a6cee15c05cea8656a935b7590d34d4cc3",
  deps    = { "coreutils", "kmod", "mkinitcpio" },
  archive = { strip = 1 },
  test    = function(p)
    local r = p.install_root .. "/usr/lib/modules/7.3.7-3-cachyos-eac"
    p:run("test -s " .. r .. "/vmlinuz"
      .. " && test -f " .. r .. "/pkgbase"
      .. " && test -f " .. r .. "/modules.order"
      .. " && test -f " .. r .. "/modules.builtin"
      .. " && test -d " .. r .. "/kernel")
  end,
}
