return {
  name    = "libnautilus-extension",
  version = "51.2-1",
  summary = "Extension API library for the Nautilus file manager (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/libnautilus-extension/libnautilus-extension-51.2-1-x86_64.pkg.tar.zst",
  sha256  = "b400bc88c4fbbc380e094a79373e01af4e7d355974da26181282abdf2b260577",
  deps    = { "glibc", "gcc", "glib" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libnautilus-extension.so.4")
    p:run("test -f " .. r .. "/usr/include/nautilus/libnautilus-extension/nautilus-extension.h")
  end,
}
