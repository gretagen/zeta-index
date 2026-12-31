return {
  name    = "gsl",
  version = "2.9",
  summary = "GNU Scientific Library (numerics)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gsl/gsl-2.9.tar.gz",
  sha256  = "137613344cdd52f0f9cbd255e17efca3057c1da1052416a7a1a52980ad60e202",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/include/gsl/gsl_math.h && ls " .. p.install_root .. "/usr/lib/libgsl.so* >/dev/null 2>&1")
  end,
}
