return {
  name    = "lightdm",
  version = "1:1.33.1-1",
  summary = "A lightweight display manager (Arch binary)",
  -- Arch's package carries the distro glue upstream does not ship: PAM
  -- services (lightdm, lightdm-autologin, lightdm-greeter), Xsession,
  -- polkit rules, sysusers/tmpfiles. The systemd unit inside is inert on
  -- this dinit host, kept only because Arch ships it.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/lightdm/lightdm-1.33.1-1-x86_64.pkg.tar.zst",
  sha256  = "3f36bc3e099554e4c644b875aa54d98c52737bb26622e3710c84a425024bd8eb",
  deps    = { "audit", "bash", "glib", "glibc", "gcc", "libgcrypt", "libX11",
              "libxcb", "libXdmcp", "libxklavier", "pam", "polkit",
              "xorg-server", "xorg-xmodmap", "xrdb" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/lightdm && test -x " .. r .. "/usr/bin/dm-tool")
    p:run("test -f " .. r .. "/etc/pam.d/lightdm && test -f " .. r .. "/etc/pam.d/lightdm-greeter")
    p:run("test -f " .. r .. "/etc/lightdm/lightdm.conf && test -x " .. r .. "/etc/lightdm/Xsession")
    p:run("test -f " .. r .. "/usr/lib/liblightdm-gobject-1.so.0")
    -- manifest-only packages skip zeta's provide-time ELF check, so the
    -- closure has to be asserted here
    p:run("! ldd " .. r .. "/usr/bin/lightdm 2>/dev/null | grep -q 'not found'")
    -- zeta never runs Arch's sysusers, so the account comes from a hook
    p:run("test -f " .. r .. "/usr/share/zeta/hooks/lightdm-user.hook")
    p:run("grep -q \"target = { \\\"lightdm\\\" }\" " .. r .. "/usr/share/zeta/hooks/lightdm-user.hook")
    p:run("grep -q 'useradd -r -M' " .. r .. "/usr/share/zeta/hooks/lightdm-user.hook")
    p:run("test \"$(stat -c %a " .. r .. "/usr/share/zeta/hooks/lightdm-user.hook)\" = \"600\"")
  end,
  -- Post-extract hook: recreate what Arch's sysusers/tmpfiles pacman hooks
  -- would do, as a zeta post-transaction hook (avahi-user.hook pattern).
  -- The greeter refuses to start without the lightdm account.
  install = function(p)
    local h = p.install_root .. "/usr/share/zeta/hooks"
    p:run("mkdir -p " .. h .. " && cat > " .. h .. "/lightdm-user.hook <<'EOF'\n"
      .. "return {\n"
      .. "  order = 50,\n"
      .. "  trigger = { op = \"install\", type = \"package\", target = { \"lightdm\" } },\n"
      .. "  action = {\n"
      .. "    when = \"post\",\n"
      .. "    exec = \"getent group lightdm >/dev/null || groupadd -r lightdm; "
      .. "getent passwd lightdm >/dev/null || useradd -r -M -g lightdm -d /var/lib/lightdm "
      .. "-s /sbin/nologin lightdm; systemd-tmpfiles --create /usr/lib/tmpfiles.d/lightdm.conf\",\n"
      .. "    description = \"create the lightdm account and its runtime directories\",\n"
      .. "  },\n"
      .. "}\n"
      .. "EOF\n"
      .. "chmod 600 " .. h .. "/lightdm-user.hook")
  end,
}
