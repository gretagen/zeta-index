return {
  name    = "libmpdclient",
  version = "2.28",
  summary = "Client library for the Music Player Daemon",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libmpdclient/libmpdclient-2.28.tar.gz",
  sha256  = "2e412e38019e5c9bfd53e920f00a5d4df5ff19594720f438c1afcc5111d02fd8",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/mpd/client.h && find " .. p.install_root .. "/usr -name 'libmpdclient.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libmpdclient.pc' | grep -q .")
  end,
}
