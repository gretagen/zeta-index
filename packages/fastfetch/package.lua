return {
  name    = "fastfetch",
  version = "2.73.1",
  summary = "System information tool (fastfetch, zeta-tracking fork)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fastfetch/fastfetch-2.73.1.tar.gz",
  sha256  = "0af41ac309feec37a39eb0a0fef42d93a573572dba18ad72525f0592ae2b0597",
  deps    = { "glibc", "zeta", "vulkan-loader" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/fastfetch && " .. p.install_root .. "/usr/bin/fastfetch --version | grep -q 2.73 && " .. p.install_root .. "/usr/bin/fastfetch -s packages --pipe | grep -qi zeta && " .. p.install_root .. "/usr/bin/fastfetch -l Haliade --pipe | grep -q Haliade")
  end,
}
