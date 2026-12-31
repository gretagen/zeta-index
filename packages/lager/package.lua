return {
  name    = "lager",
  version = "0.1.3",
  summary = "Functional reactive architecture library (headers only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lager/lager-0.1.3.tar.gz",
  sha256  = "13b083fb8f9ac81b23277cb80b3f9c144d18165019662ff54b1e972127986e15",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -d " .. p.install_root .. "/usr/include/lager && test -f " .. p.install_root .. "/usr/lib/cmake/Lager/LagerConfig.cmake")
  end,
}
