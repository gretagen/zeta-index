return {
  name    = "libstemmer",
  version = "3.2.1-1",
  summary = "Snowball stemming algorithms library (Arch binary)",
  -- Runtime dependency of tinysparql (full-text indexing).
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/libstemmer/libstemmer-3.2.1-1-x86_64.pkg.tar.zst",
  sha256  = "17f55b338b1c1f4b7d2196af36d5ef2f842cc4c48bbcad5664402d3499229588",
  deps    = { "glibc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libstemmer.so.0")
    p:run("test -f " .. r .. "/usr/include/libstemmer.h")
  end,
}
