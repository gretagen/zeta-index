return {
  name    = "fluidsynth",
  version = "2.6.4",
  summary = "SoundFont2 software synthesizer library",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/fluidsynth/fluidsynth-2.6.4.tar.gz",
  sha256  = "08170159aa2c8e38c247f5410d1167689d4274a7b1f963cf633a60e53e0b005c",
  deps    = { "glibc", "gcc", "glib", "readline", "dbus", "alsa-lib", "jack2", "pulseaudio", "libsndfile", "portaudio" },
  archive = { strip = 1 },
  test = function(p)
    p:run("find " .. p.install_root .. "/usr -name 'libfluidsynth.so.3' | grep -q . && find " .. p.install_root .. "/usr -name 'fluidsynth.pc' | grep -q . && test -x " .. p.install_root .. "/usr/bin/fluidsynth")
  end,
}
