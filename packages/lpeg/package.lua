return {
  name    = "lpeg",
  version = "1.1.0",
  summary = "Pattern-matching library for Lua (for Lua 5.5)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lpeg/lpeg-1.1.0.tar.gz",
  sha256  = "d17a9866d5494bef367d7223c1d6142371d81c7a1a427afb4d9ad5195d963d08",
  deps    = { "glibc", "lua" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/liblpeg.so && test -f " .. p.install_root .. "/usr/lib/pkgconfig/lpeg.pc && test -f " .. p.install_root .. "/usr/lib/lua/5.5/lpeg.so && LUA_CPATH='" .. p.install_root .. "/usr/lib/lua/5.5/?.so;;' lua -e 'local l = require(\"lpeg\"); assert(l.P and l.match); print(\"lpeg loads\")' | grep -q 'lpeg loads'")
  end,
}
