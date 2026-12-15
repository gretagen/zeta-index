return {
  name    = "harfbuzz-icu",
  version = "11.1.0",
  summary = "HarfBuzz ICU unicode backend (separate module)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/harfbuzz-icu/harfbuzz-icu-11.1.0.tar.gz",
  sha256  = "1056013f1249ce3dc9bf5a59966baa0aa44b7fdbdfcd80f0e6eb636b0bcaceaf",
  deps    = { "glibc", "harfbuzz", "icu" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libharfbuzz-icu.so.0 && test -f " .. p.install_root .. "/usr/include/harfbuzz/hb-icu.h && ! test -e " .. p.install_root .. "/usr/lib/libharfbuzz.so.0 && nm -D " .. p.install_root .. "/usr/lib/libharfbuzz-icu.so.0 | grep -q hb_icu_script_to_script && readelf -d " .. p.install_root .. "/usr/lib/libharfbuzz-icu.so.0 | grep -q libicuuc.so.79 && ! readelf -d " .. p.install_root .. "/usr/lib/libharfbuzz-icu.so.0 | grep -q 'libicu.*\\.so\\.78'")
  end,
}
