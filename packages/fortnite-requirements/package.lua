return {
  name    = "fortnite-requirements",
  version = "1.1.0",
  summary = "Metapackage: EAC boot chain + service to run Fortnite",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fortnite-requirements/fortnite-requirements-1.1.0.tar.gz",
  sha256  = "3d8cd475213f0faf8269ee207856a2dc6a4d9d1f4b971d400b9b1d96c94047e4",
  deps    = { "eac-boot", "easyanticheat-eos-setup", "systemd-boot-cachyos-signed", "systemd", "linux-cachyos-eac", "haliade-eac", "cachyos-eac-signing-key" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'authorizeuser' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'eac-boot' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'easyanticheat-eos-setup' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'systemd-boot-cachyos-signed' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'linux-cachyos-eac' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'haliade-eac' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README && grep -q 'cachyos-eac-signing-key' " .. p.install_root .. "/usr/share/doc/fortnite-requirements/README")
  end,
}
