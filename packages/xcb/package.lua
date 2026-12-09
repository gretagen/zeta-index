return {
  name    = "xcb",
  version = "1.17.0",
  summary = "X C Bindings stack (metapackage): protocol, core library, utilities",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xcb/xcb-1.17.0.tar.gz",
  sha256  = "7818f127e9c101979542ddab9dbe5458171d64b1f54f4daf1faa36a1fe32524d",
  deps    = { "xorgproto", "xcb-proto", "libxcb", "libX11", "xcb-util", "xcb-util-cursor", "xcb-util-image", "xcb-util-keysyms", "xcb-util-renderutil", "xcb-util-wm" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/doc/xcb/README && grep -q 'xcb-proto' " .. p.install_root .. "/usr/share/doc/xcb/README")
  end,
}
