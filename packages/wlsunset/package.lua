return {
  name    = "wlsunset",
  version = "0.4.0-1",
  summary = "Day/night gamma adjustments for Wayland compositors (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wlsunset/wlsunset-0.4.0-1-x86_64.pkg.tar.zst",
  sha256  = "74ed843103179b8335a8ead5a618937c40eba28648e8071662c997dbefaa5e96",
  deps    = { "wayland" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wlsunset")
  end,
}
