return {
  name    = "brightnessctl",
  version = "0.5.1",
  summary = "Lightweight brightness control tool",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/brightnessctl/brightnessctl-0.5.1.tar.gz",
  sha256  = "32b736aee31dff1d7354c835acbec38c9f32efc95de3db3f8dbfa91639ae16dc",
  deps    = { "systemd-libs" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/brightnessctl && " .. p.install_root .. "/usr/bin/brightnessctl --version | grep -qx 0.5")
  end,
}
