return {
  name    = "sqlite",
  version = "3.53.4-4",
  summary = "Self-contained, embeddable SQL database engine",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/sqlite/sqlite-3.53.4-4.tar.gz",
  sha256  = "c7b93ac78b071674ef9f2f00e08eebf1f40d48b0346ecffc4bd0ed3d7e8be906",
  deps    = { "glibc", "libz", "ncurses", "readline" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libsqlite3.so.0* >/dev/null && test -x " .. p.install_root .. "/usr/bin/sqlite3 && test -f " .. p.install_root .. "/usr/include/sqlite3.h && readelf -d " .. p.install_root .. "/usr/lib/libsqlite3.so.0 | grep -q SONAME && nm -D " .. p.install_root .. "/usr/lib/libsqlite3.so.0 | grep -q sqlite3_column_table_name16 && " .. p.install_root .. "/usr/bin/sqlite3 --version | grep -q 3.53")
  end,
}
