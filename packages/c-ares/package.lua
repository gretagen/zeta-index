return {
  name    = "c-ares",
  version = "1.34.9",
  summary = "Asynchronous DNS resolver library (c-ares)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/c-ares/c-ares-1.34.9.tar.gz",
  sha256  = "f4d492cfe664a7bd89ff43e00e6a3889480a644b082587e13191ed4c3fb6c8ba",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/ares_version.h && test -f " .. p.install_root .. "/usr/lib/libcares.so.2 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libcares.pc")
  end,
}
