return {
  name    = "libcups",
  version = "2.4.19-2",
  summary = "CUPS printing library (cups.pc, dev-complete)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libcups/libcups-2.4.19-2.tar.gz",
  sha256  = "6099859cdedb24a98ccdadf8bf2cb55bdc5fa95c09fdfbfc3bc7049a644a95d3",
  -- libcups.so.2 and the cups tools link libcrypt.so.1, the legacy
  -- soname. libxcrypt here is built the Arch way (--disable-obsolete-api)
  -- and only ships libcrypt.so.2, so libxcrypt-compat is what answers
  -- that soname on a machine that has nothing else providing it.
  deps    = { "glibc", "gnutls", "libpng", "libz", "avahi", "libusb", "acl", "openssl", "dbus", "pam", "libxcrypt-compat" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libcups.so* | grep -q . && PKG_CONFIG_PATH=" .. p.install_root .. "/usr/lib/pkgconfig pkg-config --exists cups && test -x " .. p.install_root .. "/usr/bin/cups-config")
  end,
}
