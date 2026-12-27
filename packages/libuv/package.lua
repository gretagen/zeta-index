return {
  name    = "libuv",
  version = "1.53.0",
  summary = "Multi-platform support library with a focus on asynchronous I/O",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libuv/libuv-1.53.0.tar.gz",
  sha256  = "c01a279fa7625a8ce3db33a02b8ee4a3191123fd3899517953761d37aae1f2ba",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/uv.h && find " .. p.install_root .. "/usr -name 'libuv.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libuv.pc' | grep -q .")
  end,
}
