return {
  name    = "zeta",
  version = "2.8-3",
  summary = "Zeta package manager for Haliade system",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/zeta/zeta-2.8-3.tar.gz",
  sha256  = "48eaad8dbe1aec46e2f81fa0221609adf1a856a119d4079a36648ddb5b6ac5bc",
  deps    = { "lua", "patchelf", "desktop-file-utils" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/zeta && test -f " .. p.install_root .. "/usr/lib/zeta/zeta.lua && ! test -f " .. p.install_root .. "/usr/lib/zeta/lib/adopt.lua && for f in " .. p.install_root .. "/usr/lib/zeta/zeta.lua " .. p.install_root .. "/usr/lib/zeta/lib/*.lua; do lua -e \"assert(loadfile('$f'))\" || exit 1; done && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/bin/zeta && grep -q -- '-Delete' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && ! grep -q -- '-Remove' " .. p.install_root .. "/usr/lib/zeta/lib/cli.lua && grep -q 'ldconfig -r' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF '/usr/lib\\n/lib' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && grep -qF 'io.open(ldconf, \"r\")' " .. p.install_root .. "/usr/lib/zeta/lib/commit.lua && " .. p.install_root .. "/usr/bin/zeta -Help | grep -q 'Usage: zeta'")
  end,
}
