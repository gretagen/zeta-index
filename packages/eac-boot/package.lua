return {
  name    = "eac-boot",
  version = "1.1.0",
  summary = "One-shot BootNext arming for the CachyOS EAC firmware entry",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/eac-boot/eac-boot-1.1.0.tar.gz",
  sha256  = "cb5da4e00002f142d7de9cae06dcf82c565b5dd114fea6e7d9d0fdbaf6d7f72b",
  deps    = { "bash", "sed" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/eac-boot && head -1 " .. p.install_root .. "/usr/bin/eac-boot | grep -q '^#!/bin/bash$' && grep -q 'efibootmgr' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'efibootmgr --bootnext' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'You may reboot now' " .. p.install_root .. "/usr/bin/eac-boot && ! grep -q 'systemctl reboot' " .. p.install_root .. "/usr/bin/eac-boot && grep -q -- '--pass' " .. p.install_root .. "/usr/bin/eac-boot && grep -q 'CachyOS EAC' " .. p.install_root .. "/usr/bin/eac-boot")
  end,
}
