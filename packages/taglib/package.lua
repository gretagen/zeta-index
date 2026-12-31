return {
  name    = "taglib",
  version = "2.3.2",
  summary = "Audio metadata (tag) reading and writing library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/taglib/taglib-2.3.2.tar.gz",
  sha256  = "316d2d61a9a9f8c77a88916dc8041d8652b5a939d1cdba25213393a6ed31f6f9",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("grep -q 'Version: 2.3.2' " .. p.install_root .. "/usr/lib/pkgconfig/taglib.pc && test -f " .. p.install_root .. "/usr/include/taglib/tag.h && test -f " .. p.install_root .. "/usr/lib/libtag.so")
  end,
}
