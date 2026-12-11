return {
  name    = "fortnite-requirements",
  version = "1.0.0",
  summary = "Metapackage: EAC boot chain + service to run Fortnite",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fortnite-requirements/fortnite-requirements-1.0.0.tar.gz",
  sha256  = "a56791bbc5c15d559f8f8f7d1abde3335eb0e23cf81316f568ca5fada545dbc8",
  deps    = { "easyanticheat-eos-setup", "systemd-boot-cachyos-signed", "systemd", "linux-cachyos-eac", "haliade-eac", "cachyos-eac-signing-key" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'authorizeuser' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'easyanticheat-eos-setup' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'systemd-boot-cachyos-signed' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'linux-cachyos-eac' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'haliade-eac' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'cachyos-eac-signing-key' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README")
  end,
}
