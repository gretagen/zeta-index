return {
  name    = "libscfg",
  version = "0.2.0-1",
  summary = "A C library for scfg (Arch binary)",
  -- scfg is the config format kanshi parses; upstream links it
  -- unconditionally (meson dependency('scfg')), so it rides with kanshi.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libscfg/libscfg-0.2.0-1-x86_64.pkg.tar.zst",
  sha256  = "c6011bb6cf785a3ba13db476f0e5836209f3016f32432f8f257e601f6f6fb53f",
  deps    = { "glibc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libscfg.so.2"
      .. " && test -f " .. p.install_root .. "/usr/lib/pkgconfig/scfg.pc"
      .. " && test -f " .. p.install_root .. "/usr/include/scfg.h")
  end,
}
