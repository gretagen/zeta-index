return {
  name    = "lightdm",
  version = "1.33.1",
  summary = "A lightweight display manager",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lightdm/lightdm-1.33.1.tar.gz",
  sha256  = "85eabb42d48ae3c52e1afbf41fc49bf1a45df512a1093bcf8e46a95fd4c3b5dd",
  deps    = { "audit", "bash", "glib", "glibc", "gcc", "libgcrypt", "libX11", "libxcb", "libXdmcp", "libxklavier", "pam", "polkit", "xorg-server", "xorg-xmodmap", "xrdb" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/lightdm && test -x " .. p.install_root .. "/usr/bin/dm-tool && test -f " .. p.install_root .. "/etc/pam.d/lightdm && test -f " .. p.install_root .. "/etc/pam.d/lightdm-greeter && test -x " .. p.install_root .. "/etc/lightdm/Xsession && grep -q '^run-directory=/run/lightdm' " .. p.install_root .. "/etc/lightdm/lightdm.conf && grep -q '^session-wrapper=/etc/lightdm/Xsession' " .. p.install_root .. "/etc/lightdm/lightdm.conf && grep -q '^minimum-uid=1000' " .. p.install_root .. "/etc/lightdm/users.conf && test -f " .. p.install_root .. "/usr/lib/liblightdm-gobject-1.so.0 && test -f " .. p.install_root .. "/usr/lib/tmpfiles.d/lightdm.conf && test -f " .. p.install_root .. "/usr/share/zeta/hooks/lightdm-user.hook && grep -q 'useradd -r -M' " .. p.install_root .. "/usr/share/zeta/hooks/lightdm-user.hook && test \"$(stat -c %a " .. p.install_root .. "/usr/share/zeta/hooks/lightdm-user.hook)\" = \"600\" && " .. p.install_root .. "/usr/bin/lightdm --version 2>&1 | grep -q 1.33.1")
  end,
}
