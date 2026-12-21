return {
  name    = "wireshark",
  version = "5.0.1-2",
  summary = "Network protocol analyzer (wireshark, tshark, dumpcap)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wireshark/wireshark-5.0.1-2.tar.gz",
  sha256  = "319ebad710d9de8fc939049b06cfb8d5294c3a2af4c50f9159909357e79a48f1",
  deps    = { "glibc", "gcc", "glib", "libpcap", "libnl", "libcap", "c-ares", "libgcrypt", "gnutls", "krb5", "libssh", "libxml2", "libz", "libzstd", "brotli", "lua", "nghttp2", "opencore-amr", "opus", "pcre2", "qtbase", "qtmultimedia", "qtsvg", "sbc", "snappy", "speexdsp" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wireshark && test -x " .. p.install_root .. "/usr/bin/tshark && test -x " .. p.install_root .. "/usr/bin/dumpcap && test -f " .. p.install_root .. "/usr/lib/libwireshark.so.20 && test -d " .. p.install_root .. "/usr/lib/wireshark && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/tshark --version | grep -q 5.0.1 && LD_LIBRARY_PATH=" .. p.install_root .. "/usr/lib " .. p.install_root .. "/usr/bin/tshark -D | grep -q . && test -f " .. p.install_root .. "/usr/share/zeta/hooks/dumpcap-caps.hook && grep -q 'cap_net_raw' " .. p.install_root .. "/usr/share/zeta/hooks/dumpcap-caps.hook")
  end,
}
