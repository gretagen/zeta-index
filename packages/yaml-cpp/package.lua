return {
  name    = "yaml-cpp",
  version = "0.8.0",
  summary = "YAML parser and emitter library for C++",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/yaml-cpp/yaml-cpp-0.8.0.tar.gz",
  sha256  = "63cec46ef0d59103fedd2ec4b5b3c5a460d3d08d2e1a93b82c4c703f21d51d4f",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/yaml-cpp/yaml.h && test -f " .. p.install_root .. "/usr/lib/libyaml-cpp.so && test -f " .. p.install_root .. "/usr/lib/pkgconfig/yaml-cpp.pc")
  end,
}
