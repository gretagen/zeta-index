return {
  name    = "fftw3",
  version = "3.3.11-2",
  summary = "Fastest Fourier Transform in the West (double + single precision)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fftw3/fftw3-3.3.11-2.tar.gz",
  sha256  = "2494ccbac33d256d220ec08f268d25e4e4d37040131f5f744812be8528e42669",
  deps    = { "glibc", "gcc" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libfftw3.so.3 && test -f " .. p.install_root .. "/usr/lib/libfftw3f.so.3 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/fftw3f.pc")
  end,
}
