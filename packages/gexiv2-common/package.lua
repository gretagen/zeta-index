return {
  name    = "gexiv2-common",
  version = "0.16.2-2",
  summary = "Common files for the GExiv2 Python overrides (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/gexiv2-common/gexiv2-common-0.16.2-2-x86_64.pkg.tar.zst",
  sha256  = "8824611dad8479fad7c3f64b348bd22da550b7a4db10f0e0d7b093d1af2b78e0",
  deps    = { "glibc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/gi/overrides/GExiv2.py")
  end,
}
