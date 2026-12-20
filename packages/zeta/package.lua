return {
  name    = "zeta",
  version = "2.8-6",
  summary = "Zeta package manager for Haliade system",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zeta/zeta-2.8-6.tar.gz",
  sha256  = "50680126f8fca9a76491b0bde2a639afbd282be817d1e2c2506093f707aaef22",
  deps    = { "lua", "patchelf", "desktop-file-utils" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/zeta && test -f " .. p.install_root .. "/usr/lib/zeta/zeta.lua && ! test -f " .. p.install_root .. "/usr/lib/zeta/lib/adopt.lua && for f in " .. p.install_root .. "/usr/lib/zeta/zeta.lua " .. p.install_root .. "/usr/lib/zeta/lib/*.lua; do lua -e \"assert(loadfile('$f'))\" || exit 1; done && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/bin/zeta && grep -q -- '-Delete' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && grep -q 'ldconfig -r' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF '/usr/lib\\n/lib' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF 'io.open(ldconf, \"r\")' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF '.migrated' " .. p.install_root .. "/usr/lib/zeta/lib/db.lua && " .. p.install_root .. "/usr/bin/zeta -Help | grep -q 'Usage: zeta'")
  end,
  install = function(p)
    p:run("db=\"" .. p.install_root .. "/var/db/zeta\"; if [ -d \"$db/dependencies\" ] && [ ! -d \"$db/dependents\" ]; then mv \"$db/dependencies\" \"$db/dependents\"; fi; if [ -d \"$db/packages\" ] && [ ! -d \"$db/constructs\" ]; then mv \"$db/packages\" \"$db/constructs\"; fi")
  end,
}
