return {
  name    = "minizip",
  version = "1:1.4-1",
  summary = "Mini zip/unzip library (Arch binary)",
  -- Linked by qtwebengine; lives in Arch's core repo, not extra.
  -- Version carries the epoch (1:), filenames never do.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/minizip/minizip-1.4-1-x86_64.pkg.tar.zst",
  sha256  = "3554d5234b053186f72205a9829ceaff6aa014d39db2e5eca4530087d71836e9",
  deps    = { "glibc", "libz" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libminizip.so.1"
      .. " && test -f " .. p.install_root .. "/usr/lib/pkgconfig/minizip.pc")
  end,
}
