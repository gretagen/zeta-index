return {
  name    = "wtype",
  version = "0.4-2",
  summary = "xdotool type for wayland (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wtype/wtype-0.4-2-x86_64.pkg.tar.zst",
  sha256  = "36ce49003b9e741b85463574d3ab35316bd27d0ef950db0e1f8540d75d68409d",
  deps    = { "xkbcommon", "wayland" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wtype")
  end,
}
