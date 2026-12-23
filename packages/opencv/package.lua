return {
  name    = "opencv",
  version = "4.14.0",
  summary = "Computer vision library (core and imgproc modules)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/opencv/opencv-4.14.0.tar.gz",
  sha256  = "ea1532a6c9afdc014026a0ef34eb4d3e0885b30daf6cc92adffda798a5b79f38",
  deps    = { "glibc", "gcc", "libz" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libopencv_core.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'libopencv_imgproc.so*' | grep -q . && find " .. p.install_root .. "/usr -name 'OpenCVConfig.cmake' | grep -q .")
  end,
}
