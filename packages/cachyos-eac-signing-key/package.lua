return {
  name    = "cachyos-eac-signing-key",
  version = "1-2",
  summary = "CachyOS EAC CA certificate for enrollment into the Secure Boot db",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/cachyos-eac-signing-key/cachyos-eac-signing-key-1-2.tar.gz",
  sha256  = "0a50fb3d5afa9584fdca314fbc377e3a78a77aa9d464b932a00ef224ca40c540",
  deps    = { "sbsigntools" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.crt && test -f " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.der && test -f " .. p.install_root .. "/var/lib/sbctl/keys/custom/db/cachyos-eac-ca.der && test -x " .. p.install_root .. "/etc/initcpio/post/sbctl && test \"$(sha256sum " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.der | cut -d' ' -f1)\" = 2decb6430e3ad1221a4e6fd32000297f13be51dc76ab76f41f26fe44c5e836ad && test \"$(openssl x509 -in " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.crt -outform DER 2>/dev/null | sha256sum | cut -d' ' -f1)\" = 2decb6430e3ad1221a4e6fd32000297f13be51dc76ab76f41f26fe44c5e836ad && cmp " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.der " .. p.install_root .. "/var/lib/sbctl/keys/custom/db/cachyos-eac-ca.der && openssl x509 -in " .. p.install_root .. "/usr/share/cachyos-eac/cachyos-eac-ca.crt -noout -subject 2>/dev/null | grep -q 'CN=CachyOS EAC CA' && grep -q 'sbverify --cert /usr/share/cachyos-eac/cachyos-eac-ca.crt' " .. p.install_root .. "/etc/initcpio/post/sbctl && grep -q '/usr/lib/initcpio/post/sbctl' " .. p.install_root .. "/etc/initcpio/post/sbctl")
  end,
}
