return {
  name    = "libsodium",
  version = "1.0.22-2",
  summary = "Modern crypto library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libsodium/libsodium-1.0.22-2.tar.gz",
  sha256  = "6639122a2b8b1114d6894da8d3b3a1a8371fcf62708218393b64831021bc75e2",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/sodium.h && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libsodium.pc && ls " .. p.install_root .. "/usr/lib/libsodium.so* >/dev/null 2>&1 && test -f " .. p.install_root .. "/usr/lib/libsodium.a")
  end,
}
