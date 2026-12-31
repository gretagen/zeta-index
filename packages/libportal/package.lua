return {
  name    = "libportal",
  version = "0.11.0-1",
  summary = "Flatpak/portable-DBus portal client library (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/libportal/libportal-0.11.0-1-x86_64.pkg.tar.zst",
  sha256  = "b25f331290f34bf10532eb55a8f25409ed53ac0ada45d6e0737edbc2455297bf",
  deps    = { "glibc", "gcc", "glib" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libportal.so.1")
    p:run("test -d " .. r .. "/usr/include/libportal")
  end,
}
