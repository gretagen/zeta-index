return {
  name    = "libslirp",
  version = "4.9.8",
  summary = "User-mode networking library for qemu and friends",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libslirp/libslirp-4.9.8.tar.gz",
  sha256  = "679fcb6e6b60a4be52b6c11c6c2eead4a0c9e6172a4e5acef76001022ccc5911",
  deps    = { "glibc", "glib" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libslirp.so.0 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/slirp.pc && test -f " .. p.install_root .. "/usr/include/slirp/libslirp.h")
  end,
}
