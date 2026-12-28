return {
  name    = "tinysparql",
  version = "3.12.0-1",
  summary = "SPARQL query library and daemon (Tracker successor, Arch binary)",
  -- nautilus links libtinysparql-3.0.so.0 directly (its search API still
  -- carries the tracker_* symbol names); libstemmer comes in as this
  -- package's own dependency for full-text indexing.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/tinysparql/tinysparql-3.12.0-1-x86_64.pkg.tar.zst",
  sha256  = "f2f75be63d3d9d76a68275f4d3749cc429c924ccd90203e1ae60c8900d518498",
  deps    = { "avahi", "glib", "glibc", "icu", "libjson-glib", "libsoup3",
              "libstemmer", "sqlite", "gcc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -f " .. r .. "/usr/lib/libtinysparql-3.0.so.0")
    p:run("test -x " .. r .. "/usr/bin/tinysparql")
    p:run("test -d " .. r .. "/usr/include/tinysparql-3.0")
  end,
}
