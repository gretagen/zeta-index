return {
  name    = "setuptools",
  version = "84.2.1-2",
  summary = "Python build system and distutils shim (setuptools)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/setuptools/setuptools-84.2.1-2.tar.gz",
  sha256  = "7b18420812020e240eb3df6217285d51f1964532bdce8e2e6dbc71b166ff2a08",
  deps    = { "python", "glibc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -d " .. p.install_root .. "/usr/lib/python3.14/site-packages/setuptools && test -d " .. p.install_root .. "/usr/lib/python3.14/site-packages/_distutils_hack && test -f " .. p.install_root .. "/usr/lib/python3.14/site-packages/distutils-precedence.pth && PYTHONPATH=$(echo " .. p.install_root .. "/usr/lib/python3.14/site-packages) python3 -c \"import setuptools; print(setuptools.__version__)\" | grep -q 84.2.1")
  end,
}
