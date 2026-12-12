return {
  name    = "eac-boot",
  version = "1.0.0",
  summary = "One-shot reboot into the CachyOS EAC firmware entry (BootNext)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/eac-boot/eac-boot-1.0.0.tar.gz",
  sha256  = "ee2f3ef69cf178619cdd86ebf4521444d5eee48ff0c236701485b45ce8e2ad53",
  deps    = { "bash", "sed", "systemd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/eac-boot && head -1 " .. p.install_root .. "/usr/bin/eac-boot | grep -q '^#!/bin/bash$' && grep -q 'efibootmgr' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'efibootmgr --bootnext' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'systemctl reboot' " .. p.install_root .. "/usr/bin/eac-boot && grep -q -- '--pass' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'CachyOS EAC' " .. p.install_root .. "/usr/bin/eac-boot")
  end,
}
