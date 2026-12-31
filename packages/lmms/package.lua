return {
  name    = "lmms",
  version = "1.2.2",
  summary = "Linux MultiMedia Studio, free music production software",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/lmms/lmms-1.2.2.tar.gz",
  sha256  = "9c50c6d91a4cd908a2c707bc20076e5399f563fda00fbd7ae7799ac84838d97f",
  deps    = { "glibc", "gcc", "qt5", "libsndfile", "fftw3", "libsamplerate", "alsa-lib", "pulseaudio", "portaudio", "jack2", "libogg", "libvorbis", "lame", "fluidsynth" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/lmms && test -f " .. p.install_root .. "/usr/lib/lmms/libsf2player.so && test -f " .. p.install_root .. "/usr/lib/lmms/libtripleoscillator.so && test -f " .. p.install_root .. "/usr/lib/lmms/libaudiofileprocessor.so && ! test -e " .. p.install_root .. "/usr/lib/lmms/libvestige.so")
  end,
}
