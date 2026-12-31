return {
  name    = "openssl4",
  version = "4.1.1",
  summary = "OpenSSL 4 runtime libraries alongside openssl 3 (Arch subset)",
  -- Arch moved to OpenSSL 4.1.1 and qtbase 6.12 links libcrypto.so.4 /
  -- libssl.so.4, but upgrading the openssl construct outright would
  -- delete libcrypto.so.3 and break every installed consumer of it
  -- (curl, gnutls, git, ...). This ships only the two 4.x runtime
  -- libraries from Arch's package: no headers, no pkgconfig, no
  -- libcrypto.so symlink, all of which would collide with the
  -- installed openssl 3.6.3, so both ABIs coexist. libcrypto.so.4
  -- itself needs libz, brotli and zstd (verified with readelf).
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/openssl4/openssl4-4.1.1.tar.zst",
  sha256  = "3da04468dff96b2f3dfdd9454ae7c4f081932dbb6011afe71ca167f65742b79e",
  deps    = { "glibc", "libz", "brotli", "zstd" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libcrypto.so.4"
      .. " && test -e " .. p.install_root .. "/usr/lib/libssl.so.4"
      .. " && test ! -e " .. p.install_root .. "/usr/include/openssl/opensslv.h")
  end,
}
