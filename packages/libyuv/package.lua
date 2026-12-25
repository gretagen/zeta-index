return {
  name    = "libyuv",
  version = "r2921+644251f25-2",
  summary = "Library for YUV scaling",
  -- Repack of the zeta-nemesis payload with libyuv.pc added: rustdesk's
  -- scrap crate probes pkg-config for libyuv when the workspace's
  -- linux-pkg-config feature is on, and the old payload shipped only
  -- the shared library and headers. Same files otherwise.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libyuv/libyuv-r2921-2.tar.gz",
  sha256  = "044b766381e267853799004fed9f02b5b30dc31d47ee97aa997b0cd8c4824dfa",
  deps    = { "libgcc", "libstdc++", "libjpeg-turbo" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libyuv.so"
      .. " && test -f " .. p.install_root .. "/usr/include/libyuv.h"
      .. " && test -f " .. p.install_root .. "/usr/lib/pkgconfig/libyuv.pc")
  end,
}
