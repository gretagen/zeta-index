return {
  name    = "eac-boot",
  version = "1.2.0",
  summary = "One-shot BootNext arming for the CachyOS EAC firmware entry",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/eac-boot/eac-boot-1.2.0.tar.gz",
  sha256  = "a05020309979ec1d08576c616e1f80ce727510be54cbfcdd24edd89351e7d052",
  deps    = { "bash", "sed", "haliade-eac" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/eac-boot && head -1 " .. p.install_root .. "/usr/bin/eac-boot | grep -q '^#!/bin/bash$' && grep -q 'efibootmgr' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'efibootmgr --bootnext' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'build-eac-initramfs' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'You may reboot' " .. p.install_root .. "/usr/bin/eac-boot && ! grep -q 'systemctl reboot' " .. p.install_root .. "/usr/bin/eac-boot && grep -q -- '--pass' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'CachyOS EAC' " .. p.install_root .. "/usr/bin/eac-boot")
  end,
}
