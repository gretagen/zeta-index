return {
  name    = "luakit",
  version = "2.4.0",
  summary = "Customizable webkit web browser",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/luakit/luakit-2.4.0.tar.gz",
  sha256  = "206ce73a846dbaac379574f7518933a20b85161441aee76e1db28cd43d8d2564",
  deps    = { "glibc", "gtk3", "webkit2gtk-4.1", "luajit", "sqlite", "lua-filesystem", "harfbuzz-icu", },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/luakit && test -f " .. p.install_root .. "/usr/lib/luakit/luakit.so && test -f " .. p.install_root .. "/usr/share/luakit/lib/lousy/init.lua && test -f " .. p.install_root .. "/etc/xdg/luakit/rc.lua && test -f " .. p.install_root .. "/usr/share/applications/luakit.desktop && test -f " .. p.install_root .. "/usr/share/man/man1/luakit.1 && " .. p.install_root .. "/usr/bin/luakit -V | grep -q 'luakit 2.4.0'")
  end,
}
