return {
  name    = "vis",
  version = "0.9.r551.g4f482fe5",
  summary = "Modal vi-like editor with Lua scripting",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/vis/vis-0.9.r551.g4f482fe5.tar.gz",
  sha256  = "3dec01fa53ff95dc7918c5a25c819a6920244ead044fd604b160182547cec1fb",
  deps    = { "acl", "bash", "file", "glibc", "lua", "ncurses", "lpeg" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/vis && " .. p.install_root .. "/usr/bin/vis -v | grep -q 'vis v0.9.r551.g4f482fe5 +curses +lua +lpeg +acl' && ! " .. p.install_root .. "/usr/bin/vis -v | grep -q '+tre' && test -f " .. p.install_root .. "/etc/vis/visrc.lua && test -f " .. p.install_root .. "/usr/share/vis/lexers/lua.lua && test -f " .. p.install_root .. "/usr/share/man/man1/vis.1 && test -f " .. p.install_root .. "/usr/share/doc/vis/LICENSE")
  end,
}
