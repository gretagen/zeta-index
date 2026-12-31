return {
  name    = "aml",
  version = "1.0.0-1",
  summary = "Another Main Loop, async event loop library (Arch binary)",
  -- Runtime dependency of vali (its event loop), which kanshi pulls in
  -- for the varlink ipc feature.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/aml/aml-1.0.0-1-x86_64.pkg.tar.zst",
  sha256  = "d3a87fac8acf0b557f408a6911cabc2385b54275f7b81049fc0227e4af8a13cb",
  deps    = { "glibc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libaml.so.1"
      .. " && test -f " .. p.install_root .. "/usr/lib/pkgconfig/aml1.pc"
      .. " && test -d " .. p.install_root .. "/usr/include/aml1")
  end,
}
