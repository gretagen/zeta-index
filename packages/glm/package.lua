return {
  name    = "glm",
  version = "1.0.3",
  summary = "OpenGL Mathematics (header-only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/glm/glm-1.0.3.tar.gz",
  sha256  = "50f1ca5b6f4c8f3ce5716a60e95f64eac05e1b09fca541fb688dae49cb4e61dc",
  deps    = {},
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/glm/glm.hpp && test -f " .. p.install_root .. "/usr/include/glm/gtx/string_cast.hpp && ! test -e " .. p.install_root .. "/usr/include/glm/CMakeLists.txt")
  end,
}
