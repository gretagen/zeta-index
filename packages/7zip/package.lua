return {
  name    = "7zip",
  version = "26.03",
  summary = "File archiver for extremely high compression",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/7zip/7zip-26.03.tar.gz",
  sha256  = "1e22f66febb22238a550756eea65e16e722030d51d787f24338b505878b966da",
  deps    = { "bash", "gcc", "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/lib/7zip/7z && test -f " .. p.install_root .. "/usr/lib/7zip/7z.so && test -x " .. p.install_root .. "/usr/bin/7z && " .. p.install_root .. "/usr/lib/7zip/7z | grep -q 26.03")
  end,
}
