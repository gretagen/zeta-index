return {
  name    = "foundation",
  version = "0.3.2",
  summary = "Haliade system deployment tool (tower, capture, harness, ladder)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/foundation/foundation-0.3.2.tar.gz",
  sha256  = "584393daa1a1cf86b55bc5d6f2dd456b3f02b8d226a2e71aa4d803e2623b94f1",
  deps    = { "bash", "btrfs-progs", "e2fsprogs", "util-linux", "dosfstools", "limine", "rsync", "chronos", "bubblewrap", "xorriso", "squashfs-tools", "gdisk" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/tower && test -x " .. p.install_root .. "/usr/bin/capture && test -x " .. p.install_root .. "/usr/bin/harness && bash -n " .. p.install_root .. "/usr/bin/tower && bash -n " .. p.install_root .. "/usr/bin/capture && bash -n " .. p.install_root .. "/usr/bin/harness && " .. p.install_root .. "/usr/bin/tower help | grep -q 'tower place' && grep -q 'Usage: capture' " .. p.install_root .. "/usr/bin/capture && " .. p.install_root .. "/usr/bin/tower help | grep -q -- '--shell' && grep -q 'ensure_merge()' " .. p.install_root .. "/usr/bin/tower && ! grep -q '^<<<<<<<' " .. p.install_root .. "/usr/bin/tower && ! grep -q 'sysrq-trigger; }' " .. p.install_root .. "/usr/bin/capture && test -x " .. p.install_root .. "/usr/bin/ladder && bash -n " .. p.install_root .. "/usr/bin/ladder && " .. p.install_root .. "/usr/bin/ladder | grep -q 'Usage: ladder' && " .. p.install_root .. "/usr/bin/ladder | grep -q 'attached with the harness'")
  end,
}
