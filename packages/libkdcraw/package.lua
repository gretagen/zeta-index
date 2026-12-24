return {
  name    = "libkdcraw",
  version = "26.12.0",
  summary = "KDE wrapper library around libraw for RAW files",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libkdcraw/libkdcraw-26.12.0.tar.gz",
  sha256  = "643e94097976cd7b8e718157d794ce63afaf73a96cd2d2f6fb9e1a140b5724fb",
  deps    = { "glibc", "gcc", "qtbase", "libraw" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libKDcrawQt6.so && test -f " .. p.install_root .. "/usr/lib/cmake/KDcrawQt6/KDcrawQt6Config.cmake")
  end,
}
