return {
  name    = "libmpdclient",
  version = "2.28",
  summary = "Client library for the Music Player Daemon",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libmpdclient/libmpdclient-2.28.tar.gz",
  sha256  = "e197a476f760a83c468431f8143b728ff056f18b7c8db32f854cb7ddec660b13",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/mpd/client.h && find " .. p.install_root .. "/usr -name 'libmpdclient.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libmpdclient.pc' | grep -q .")
  end,
}
