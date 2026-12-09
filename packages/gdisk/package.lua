return {
  name    = "gdisk",
  version = "1.0.10",
  summary = "GPT fdisk text-mode partitioning tool (gdisk, sgdisk, cgdisk, fixparts)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gdisk/gdisk-1.0.10.tar.gz",
  sha256  = "4ef38a5e8008e974c38763fea272d557fa2b04faa8153fb9de3581228497fe9a",
  deps    = { "glibc", "gcc", "util-linux", "ncurses", "popt" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/gdisk && test -x " .. p.install_root .. "/usr/bin/sgdisk && test -x " .. p.install_root .. "/usr/bin/cgdisk && test -x " .. p.install_root .. "/usr/bin/fixparts && test -f " .. p.install_root .. "/usr/share/man/man8/sgdisk.8 && " .. p.install_root .. "/usr/bin/sgdisk --version | grep -q '1.0.10' && T=/tmp/gdisk-test.$$ && mkdir -p $T && dd if=/dev/zero of=$T/disk.img bs=1M count=64 2>/dev/null && " .. p.install_root .. "/usr/bin/sgdisk -o $T/disk.img >/dev/null 2>&1 && " .. p.install_root .. "/usr/bin/sgdisk -n 0:0:0 -c 0:zeta $T/disk.img >/dev/null 2>&1 && " .. p.install_root .. "/usr/bin/sgdisk -p $T/disk.img 2>/dev/null | grep -q zeta && rm -rf $T")
  end,
}
