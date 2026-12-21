return {
  name    = "wireshark",
  version = "5.0.1",
  summary = "Network protocol analyzer (wireshark, tshark, dumpcap)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wireshark/wireshark-5.0.1.tar.gz",
  sha256  = "6f8aecee37b00013c5b607a202287bbd3b5a058788d6f36ada6b5bebdaf5f76b",
  deps    = { "glibc", "gcc", "glib", "libpcap", "libnl", "libcap", "c-ares", "libgcrypt", "gnutls", "krb5", "libssh", "libxml2", "libz", "libzstd", "brotli", "lua", "nghttp2", "opencore-amr", "opus", "pcre2", "qtbase", "qtmultimedia", "qtsvg", "sbc", "snappy", "speexdsp" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wireshark && test -x " .. p.install_root .. "/usr/bin/tshark && test -x " .. p.install_root .. "/usr/bin/dumpcap && test -f " .. p.install_root .. "/usr/lib/libwireshark.so.20 && test -d " .. p.install_root .. "/usr/lib/wireshark && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/tshark --version | grep -q 5.0.1 && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/tshark -D | grep -q .")
  end,
}
