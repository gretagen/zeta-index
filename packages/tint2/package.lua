return {
  name    = "tint2",
  version = "17.0.2-7",
  summary = "Basic, good-looking task manager for WMs (Arch binary)",
  -- Packaged from Arch extra: the github.com/semplice/tint2 link is the
  -- historical mirror whose tags stop at v0.12.6, while current upstream
  -- lives at gitlab.com/o9000/tint2 (17.0.2). Arch also carries three
  -- crash fixes (segfault on some app launches, fortify-source startup
  -- crash, systray event crash) as patches, which a raw source build
  -- would skip.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/tint2/tint2-17.0.2-7-x86_64.pkg.tar.zst",
  sha256  = "982c7371a9bcd2887a6230a5e109685fc75324b5ae7c5a3ba871915f451e1c77",
  deps    = { "gtk3", "imlib2", "startup-notification" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/tint2")
    p:run("test -x " .. r .. "/usr/bin/tint2conf")
    p:run("test -f " .. r .. "/etc/xdg/tint2/tint2rc")
    p:run("! ldd " .. r .. "/usr/bin/tint2 2>/dev/null | grep -q 'not found'")
  end,
}
