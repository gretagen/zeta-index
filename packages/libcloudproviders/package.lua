return {
  name    = "libcloudproviders",
  version = "0.4.2-1",
  summary = "DBus interface for cloud provider integration (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/libcloudproviders/libcloudproviders-0.4.2-1-x86_64.pkg.tar.zst",
  sha256  = "0deab0e90833a1f7600a8c13cef3c4fcc0a998d446e5f4e497200a734ac27195",
  deps    = { "glibc", "gcc", "glib" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libcloudproviders.so.0")
    p:run("test -f " .. r .. "/usr/include/cloudproviders/cloudproviders.h")
  end,
}
