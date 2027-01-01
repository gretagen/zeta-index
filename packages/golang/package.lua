return {
  name    = "golang",
  version = "1.27.5",
  summary = "Go compiler and standard toolchain",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/golang/golang-1.27.5.tar.gz",
  sha256  = "330b8aa04d0c20c4e4af50725c7f067d92bf496ce6db82b0088001c928e623b1",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/go && test -x " .. p.install_root .. "/usr/bin/gofmt && " .. p.install_root .. "/usr/bin/go version | grep -q 'go1.27' && " .. p.install_root .. "/usr/bin/go env GOROOT | grep -q '/usr/lib/go'")
  end,
}
