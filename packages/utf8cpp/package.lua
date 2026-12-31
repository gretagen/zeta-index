return {
  name    = "utf8cpp",
  version = "4.2.1",
  summary = "Header-only UTF-8 library for C++",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/utf8cpp/utf8cpp-4.2.1.tar.gz",
  sha256  = "e7ded70f2bb30a5ddebd3ad823ab8da9ce06d0f74d8ee750e75d6d9d19d7d61e",
  deps    = {},
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/utf8cpp/utf8.h && test -f " .. p.install_root .. "/usr/share/utf8cpp/cmake/utf8cppConfig.cmake")
  end,
}
