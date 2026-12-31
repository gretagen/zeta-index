return {
  name    = "cython",
  version = "3.3.1",
  summary = "Cython compiler for Python C extensions",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/cython/cython-3.3.1.tar.gz",
  sha256  = "77b9da558ef7ad00eb5c175aa96cf8fdb40d315c5e8f30a10c9ecf4998833384",
  deps    = { "glibc", "python" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/cython && test -x " .. p.install_root .. "/usr/bin/cythonize && test -x " .. p.install_root .. "/usr/bin/cygdb && test -L " .. p.install_root .. "/usr/bin/cython3 && test \"$(readlink " .. p.install_root .. "/usr/bin/cython3)\" = cython && PYTHONPATH=" .. p.install_root .. "/usr/lib/python3.14/site-packages " .. p.install_root .. "/usr/bin/cython --version 2>&1 | grep -q '^Cython version 3.3.1$' && PYTHONPATH=" .. p.install_root .. "/usr/lib/python3.14/site-packages python3 -c \"import Cython; assert Cython.__version__ == '3.3.1'; assert Cython.__file__.startswith('" .. p.install_root .. "/usr/lib/python3.14/site-packages/')\" && printf 'def f(x):\\n    return x + 1\\n' > " .. p.install_root .. "/../zeta_cython_test.pyx && PYTHONPATH=" .. p.install_root .. "/usr/lib/python3.14/site-packages " .. p.install_root .. "/usr/bin/cython -o " .. p.install_root .. "/../zeta_cython_test.c " .. p.install_root .. "/../zeta_cython_test.pyx && test -s " .. p.install_root .. "/../zeta_cython_test.c")
  end,
}
