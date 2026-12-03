return {
  name    = "lua-filesystem",
  version = "1.9.0",
  summary = "luafilesystem (lfs) C module for LuaJIT/Lua 5.1",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lua-filesystem/lua-filesystem-1.9.0.tar.gz",
  sha256  = "3c9073f8132c53652b17f956138c01a579eededee3eab849e0efb78fb58584b2",
  deps    = { "glibc", "luajit" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/lua/5.1/lfs.so && LUA_CPATH=" .. p.install_root .. "/usr/lib/lua/5.1/?.so luajit -e \"assert(require('lfs').currentdir())\"")
  end,
}
