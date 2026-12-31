return {
  name    = "xcb-util-xrm",
  version = "1.3",
  summary = "XCB utility functions for the X resource manager",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xcb-util-xrm/xcb-util-xrm-1.3.tar.gz",
  sha256  = "6d592278925d8c968e2cfd5d8724ed4eec362654dfa64b5e45f64c77e9fb7b17",
  deps    = { "glibc", "libxcb", "xcb-util" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/xcb/xcb_xrm.h && find " .. p.install_root .. "/usr -name 'xcb-xrm.pc' | grep -q . && find " .. p.install_root .. "/usr -name 'libxcb-xrm.so*' | grep -q .")
  end,
}
