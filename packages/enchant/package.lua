return {
  name    = "enchant",
  version = "2.8.21-2",
  summary = "Spell-checking library (hunspell provider only)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/enchant/enchant-2.8.21-2.tar.gz",
  sha256  = "ad66a6c90949f5b903677e6ad2e2f24e18579e1678b10fc2df6fe2cd9ed7dc26",
  deps    = { "glibc", "glib", "libstdc++", "hunspell" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libenchant-2.so.2 && test -x " .. p.install_root .. "/usr/bin/enchant-2 && test -x " .. p.install_root .. "/usr/bin/enchant-lsmod-2 && test -e " .. p.install_root .. "/usr/lib/enchant-2/enchant_hunspell.so && test -e " .. p.install_root .. "/usr/share/enchant-2/enchant.ordering && ! test -e " .. p.install_root .. "/usr/lib/enchant-2/enchant_aspell.so && ! test -e " .. p.install_root .. "/usr/lib/enchant-2/enchant_hspell.so && ! test -e " .. p.install_root .. "/usr/lib/enchant-2/enchant_nuspell.so && ! test -e " .. p.install_root .. "/usr/lib/enchant-2/enchant_voikko.so && ! readelf -d " .. p.install_root .. "/usr/lib/enchant-2/enchant_hunspell.so | grep -q libicu")
  end,
}
