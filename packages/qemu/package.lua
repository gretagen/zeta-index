return {
  name    = "qemu",
  version = "11.1.4",
  summary = "QEMU machine emulator and virtualizer",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qemu/qemu-11.1.4.tar.gz",
  sha256  = "36ec3395b3bc528b71440d58cdf2f4187bcc842413c184ce51a0a79edf1c0e43",
  deps    = { "glibc", "gcc", "glib", "libz", "pixman", "curl", "gnutls", "libgcrypt", "libssh", "libseccomp", "sdl2", "gtk3", "libusb", "libslirp", "libzstd", "libpng", "libjpeg-turbo", "dbus", "alsa-lib", "pulseaudio", "pipewire", "libfuse3", "snappy", "bzip2", "lzo", "systemd-libs", "libbpf", "pam", "keyutils", "libelf", "mesa-drivers", "ncurses", "sndio" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/qemu-system-x86_64 && test -x " .. p.install_root .. "/usr/bin/qemu-x86_64 && test -x " .. p.install_root .. "/usr/bin/qemu-img && " .. p.install_root .. "/usr/bin/qemu-system-x86_64 --version | grep -q '11.1.4' && " .. p.install_root .. "/usr/bin/qemu-x86_64 --version | grep -q '11.1.4' && " .. p.install_root .. "/usr/bin/qemu-img --version | grep -q '11.1.4'")
  end,
}
