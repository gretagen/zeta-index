return {
  name    = "autoconf-archive",
  version = "2024.10.16",
  summary = "Collection of freely re-usable Autoconf macros",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/autoconf-archive/autoconf-archive-2024.10.16.tar.gz",
  sha256  = "ca7babdcd3d6451af44dacef87c90cea4a7ad98a0fd18f51e9b97b9e08923d42",
  deps    = { "autoconf" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/share/aclocal/ax_*.m4 | grep -q . && test -f " .. p.install_root .. "/usr/share/aclocal/ax_is_release.m4")
  end,
}
