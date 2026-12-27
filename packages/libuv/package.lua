return {
  name    = "libuv",
  version = "1.53.0",
  summary = "Multi-platform support library with a focus on asynchronous I/O",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libuv/libuv-1.53.0.tar.gz",
  sha256  = "dab9a45506a363bfae57073765ab418e538cce20db8c2f7955d559acebf6766e",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/uv.h && find " .. p.install_root .. "/usr -name 'libuv.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libuv.pc' | grep -q .")
  end,
}
