return {
  name    = "zeta",
  version = "2.8-11",
  summary = "Zeta package manager for Haliade system",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zeta/zeta-2.8-11.tar.gz",
  sha256  = "532d32e6dbfadad10fe4d25f47b074ecc879400879643e212ad0f2c3e05e86a4",
  deps    = { "lua", "patchelf", "desktop-file-utils" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/zeta && test -f " .. p.install_root .. "/usr/lib/zeta/zeta.lua && ! test -f " .. p.install_root .. "/usr/lib/zeta/lib/adopt.lua && for f in " .. p.install_root .. "/usr/lib/zeta/zeta.lua " .. p.install_root .. "/usr/lib/zeta/lib/*.lua; do lua -e \"assert(loadfile('$f'))\" || exit 1; done && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/bin/zeta && grep -q -- '-Delete' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && grep -q 'inspect = function' " .. p.install_root .. "/usr/lib/zeta/zeta.lua && grep -q 'ldconfig -r' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF '/usr/lib\\n/lib' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF 'io.open(ldconf, \"r\")' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF '.migrated' " .. p.install_root .. "/usr/lib/zeta/lib/db.lua && grep -qF 'function log.step_loud' " .. p.install_root .. "/usr/lib/zeta/lib/log.lua && grep -qF 'log.step_loud' " .. p.install_root .. "/usr/lib/zeta/lib/builder.lua && grep -qF '\"zeta-monsters\"' " .. p.install_root .. "/usr/lib/zeta/lib/repo.lua && grep -qF '\"extra-generators\"' " .. p.install_root .. "/usr/lib/zeta/lib/repo.lua && grep -qF 'pre_fetched' " .. p.install_root .. "/usr/lib/zeta/lib/actions.lua && ! grep -qF 'stage_now' " .. p.install_root .. "/usr/lib/zeta/lib/actions.lua && " .. p.install_root .. "/usr/bin/zeta -Help | grep -q 'Usage: zeta'")
  end,
  install = function(p)
    p:run("db=\"" .. p.install_root .. "/var/db/zeta\"; if [ -d \"$db/dependencies\" ] && [ ! -d \"$db/dependents\" ]; then mv \"$db/dependencies\" \"$db/dependents\"; fi; if [ -d \"$db/packages\" ] && [ ! -d \"$db/constructs\" ]; then mv \"$db/packages\" \"$db/constructs\"; fi")
  end,
}
