return {
  name    = "lightdm-gtk-greeter",
  version = "1:2.0.9-2",
  summary = "GTK+ greeter for LightDM (Arch binary)",
  -- lightdm's configure defaults to greeter session lightdm-gtk-greeter
  -- and core lightdm ships no greeter, so without this the display
  -- manager has nothing to present at login.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/lightdm-gtk-greeter/lightdm-gtk-greeter-2.0.9-2-x86_64.pkg.tar.zst",
  sha256  = "cb2d0de9a3c036299861074c81a3ff29197e87ed400f803602dbc357ef33e808",
  deps    = { "gtk3", "lightdm" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/lightdm-gtk-greeter")
    p:run("test -f " .. r .. "/etc/lightdm/lightdm-gtk-greeter.conf")
    p:run("test -f " .. r .. "/usr/share/xgreeters/lightdm-gtk-greeter.desktop")
    p:run("! ldd " .. r .. "/usr/bin/lightdm-gtk-greeter 2>/dev/null | grep -q 'not found'")
  end,
}
