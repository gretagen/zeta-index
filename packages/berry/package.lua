return {
  name    = "berry",
  version = "0.1.13",
  summary = "Healthy, bite-sized X11 window manager",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/berry/berry-0.1.13.tar.gz",
  sha256  = "1279f883e54b94a926b77f62cdae8c52f137bc9b5dbdf85b85fc33cf1f202204",
  deps    = { "glibc", "libX11", "libXft", "libXinerama", "freetype", "fontconfig" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/berry && test -x " .. p.install_root .. "/usr/bin/berryc && " .. p.install_root .. "/usr/bin/berryc -v | grep -q 'berryc 0.1.13' && test -f " .. p.install_root .. "/usr/share/man/man1/berry.1 && test -f " .. p.install_root .. "/usr/share/man/man1/berryc.1")
  end,
}
