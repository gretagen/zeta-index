return {
  name    = "wlr-randr",
  version = "0.5.0-1",
  summary = "Utility to manage outputs of a Wayland compositor (Arch binary)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/wlr-randr/wlr-randr-0.5.0-1-x86_64.pkg.tar.zst",
  sha256  = "cbefba7fd65a384eb44b12df6fbd36d871782827f21a4c793bff171a298887c9",
  deps    = { "wayland", "glibc" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/wlr-randr")
  end,
}
