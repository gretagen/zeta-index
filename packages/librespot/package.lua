return {
  name    = "librespot",
  version = "0.8.0",
  summary = "Open source Spotify client library and Connect receiver",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/librespot/librespot-0.8.0.tar.gz",
  sha256  = "ae418a027876e780eb88c02fd727342a5773a0d141079f7960414c6e5028fe05",
  deps    = { "glibc", "gcc", "openssl", "alsa-lib" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/librespot && " .. p.install_root .. "/usr/bin/librespot --version | grep -q 'librespot 0.8.0'")
  end,
}
