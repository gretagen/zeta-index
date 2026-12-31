return {
  name    = "kbd",
  version = "2.10.0-3",
  summary = "Keyboard and console utilities (loadkeys, setfont, dumpkeys, showkey, etc.)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kbd/kbd-2.10.0-3.tar.gz",
  sha256  = "d37bdae36184c7ff620e573dc1d31a47cba240ae32300a3c7288ad52da40dbd4",
  deps    = { "glibc", "pam", "xkbcommon" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/loadkeys && test -x " .. p.install_root .. "/usr/bin/setfont")
    -- Haliade default console fonts (Unispace): pin the CONTENT so a payload
    -- regression cannot silently restore kbd's stock default8x16.
    p:run("sha256sum " .. p.install_root .. "/usr/share/consolefonts/default8x16.psfu.gz | grep -q ^8349dfca24540f4f5d1bcde2c7cfaba2aabfa9377674b15625e3340a7a3e5102")
    p:run("sha256sum " .. p.install_root .. "/usr/share/consolefonts/default8x32.psfu.gz | grep -q ^98d843224d7467595f53244da9f44d9ef4af8e1c7c9109f4012d8e331fb34ffd")
    -- Riomekan easter egg fonts: same content pin, so the payload can never
    -- silently drop them again.
    p:run("sha256sum " .. p.install_root .. "/usr/share/consolefonts/riomekan.psfu.gz | grep -q ^0bb1c515f8c5f633727729b757122d1ce35c76077f404c5d22030c6ba029aad2")
    p:run("sha256sum " .. p.install_root .. "/usr/share/consolefonts/riomekan-big.psfu.gz | grep -q ^3a71cae547e8854e8515e58f111ac907c044c200884dcf825c8bf4200a04767e")
  end,
}
