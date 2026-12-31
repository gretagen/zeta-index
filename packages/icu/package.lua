return {
  name    = "icu",
  version = "79.1-2",
  summary = "International Components for Unicode (headers + tools, plus ICU 78 runtime for Qt5)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/icu/icu-79.1-2.tar.gz",
  sha256  = "9cbe3d6eba0c6dd2bedeedce7eccaea899dab90f7e24c9f838fb3dee54a1e97d",
  deps    = { "glibc", "gcc", "libgcc", "libstdc++" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/unicode/ucnv.h"
      .. " && (test -f " .. p.install_root .. "/usr/lib/pkgconfig/icu-uc.pc -o -f " .. p.install_root .. "/usr/lib64/pkgconfig/icu-uc.pc)"
      -- Arch's qt5-base links libicui18n.so.78; the index icu moved to
      -- 79 while Qt6 needs .79, so both sonames ride in one payload.
      .. " && test -f " .. p.install_root .. "/usr/lib/libicui18n.so.78"
      .. " && test -f " .. p.install_root .. "/usr/lib/libicui18n.so.79")
  end,
}
