return {
  name    = "immer",
  version = "0.9.1",
  summary = "Immutable data structures for C++ (headers only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/immer/immer-0.9.1.tar.gz",
  sha256  = "2046f99560de948cb94dc316bd4ffc24028b574e3fa6fe251ef0b23212a358bc",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d " .. p.install_root .. "/usr/include/immer && test -f " .. p.install_root .. "/usr/lib/cmake/Immer/ImmerConfig.cmake")
  end,
}
