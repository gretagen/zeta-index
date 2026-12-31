return {
  name    = "xapp-symbolic-icons",
  version = "1.1.2",
  summary = "Symbolic icons for GTK applications and projects",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/xapp-symbolic-icons/xapp-symbolic-icons-1.1.2.tar.gz",
  sha256  = "056962d8882327d4359b817e982418f8abfec72452e5799d14333c9a39e22f31",
  deps    = { "hicolor-icon-theme" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -n \"$(find " .. p.install_root .. "/usr/share/icons -name '*.svg' | head -1)\"")
  end,
}
