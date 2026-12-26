return {
  name    = "vali",
  version = "0.1.1-2",
  summary = "A C library and code generator for Varlink (Arch binary)",
  -- Kanshi's ipc feature is built against this (kanshictl is its client);
  -- vali itself links aml for its event loop.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/vali/vali-0.1.1-2-x86_64.pkg.tar.zst",
  sha256  = "bdc7bca12a5da90ebb18163127706cd4d8a96b45c9bbe0eb8b210d20248b35c7",
  deps    = { "aml", "glibc", "json-c" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/vali"
      .. " && test -f " .. p.install_root .. "/usr/lib/libvali.so.1"
      .. " && test -f " .. p.install_root .. "/usr/lib/pkgconfig/vali.pc")
  end,
}
