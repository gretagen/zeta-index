return {
  name    = "gcc",
  version = "16.2.0",
  summary = "GNU Compiler Collection (C and C++ front ends, libstdc++)",
  url     = "https://files.spectoria.dev/zeta-monsters/gcc-16.2.0.tar.gz",
  sha256  = "787062eff1b04b508ac0eb49ad1f3a26177adb23ce36cd35ba4407ecbff18427",
  deps    = { "glibc", "libzstd", "zstd" },
  archive = { strip = 1 },
  -- POSIX front-end names the payload does not ship: plenty of tools
  -- probe `cc` by name (cc-rs defaults to it, POSIX mandates both
  -- names). Created in staging between extract and commit, the same
  -- way doas gets its setuid bit; ln -sf keeps the hook idempotent if
  -- a future payload carries them itself.
  install = function(p)
    p:run("ln -sf gcc " .. p.install_root .. "/usr/bin/cc")
    p:run("ln -sf gcc " .. p.install_root .. "/usr/bin/c99")
  end,
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/gcc && test -x " .. r .. "/usr/libexec/gcc/x86_64-pc-linux-gnu/16.2.0/cc1")
    p:run("test -L " .. r .. "/usr/bin/cc && test \"$(readlink " .. r .. "/usr/bin/cc)\" = \"gcc\"")
    p:run("test -L " .. r .. "/usr/bin/c99 && test \"$(readlink " .. r .. "/usr/bin/c99)\" = \"gcc\"")
    p:run(r .. "/usr/bin/cc --version | grep -q 16.2")
  end,
}
