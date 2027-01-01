return {
  name    = "lynucks-hal-headers",
  version = "7.4.0",
  summary = "Prepared 7.4.0-hal kernel tree for out-of-tree module builds",
  url     = "https://github.com/gretagen/hal-lynucks/releases/download/lynucks-hal-7.4.0/lynucks-hal-headers-7.4.0.tar.gz",
  sha256  = "27668f7ab1c485a99c788e01c6ddff6abe60aa6c91d60ef20ff3492c1fec2821",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/src/linux-headers-7.4.0-hal/Makefile"
      .. " && test -f " .. p.install_root .. "/usr/src/linux-headers-7.4.0-hal/.config")
  end,
}
