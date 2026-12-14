return {
  name    = "lavat",
  version = "3.0.0",
  summary = "Lava lamp simulator for the terminal",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lavat/lavat-3.0.0.tar.gz",
  sha256  = "0a92925047b7726fb86a6cd2c352c69dff7600e19b172a1c81a9cb6dcdc4125c",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/lavat && " .. p.install_root .. "/usr/bin/lavat -h >/dev/null && " .. p.install_root .. "/usr/bin/lavat -h | grep -q 'Usage: lavat' && " .. p.install_root .. "/usr/bin/lavat -h | grep -q 'Enable gravity' && " .. p.install_root .. "/usr/bin/lavat -h | grep -q 'Enable gradient mode'")
  end,
}
