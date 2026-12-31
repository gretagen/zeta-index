return {
  name    = "nodejs",
  version = "26.14.0",
  summary = "Node.js LTS runtime with npm",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/nodejs/nodejs-26.14.0.tar.gz",
  sha256  = "92b4f5f31a685b41cab37ade4c1640e10c4367c2afdee8b3d4298c9bbf4d1ef9",
  deps    = { "glibc", "gcc", "libatomic" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/node && test -x " .. p.install_root .. "/usr/bin/npm && test -x " .. p.install_root .. "/usr/bin/npx && test -f " .. p.install_root .. "/usr/lib/node_modules/npm/bin/npm-cli.js && test -f " .. p.install_root .. "/usr/include/node/node_api.h && test -f " .. p.install_root .. "/usr/share/man/man1/node.1 && test -f " .. p.install_root .. "/usr/share/doc/node/LICENSE && " .. p.install_root .. "/usr/bin/node --version | grep -q 'v26.14' && PATH=" .. p.install_root .. "/usr/bin:$PATH " .. p.install_root .. "/usr/bin/npm --version | grep -q '11.' && " .. p.install_root .. "/usr/bin/node -e \"console.log(6*7)\" | grep -q 42 && " .. p.install_root .. "/usr/bin/node -e \"require('node:fs'); console.log('ok')\" | grep -q ok")
  end,
}
