return {
  name    = "gst-plugins-good",
  version = "1.28.7",
  summary = "GStreamer 'good' plugins (mature, permissive license)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gst-plugins-good/gst-plugins-good-1.28.7.tar.gz",
  sha256  = "91b7a48763ca78a96cc60e6f8cad180c02045af5f30fb2accc94ee58bda62337",
  deps    = { "glibc", "gcc", "gstreamer", "gst-plugins-base-libs", "orc", "libpng", "libz", "bzip2", "flac", "libsoup3", "speex", "mpg123", "libvpx", "taglib", "pulseaudio", "gdk-pixbuf", "libjpeg-turbo", "v4l-utils", "libgudev", "gtk3", "cairo", "lame", "nettle", "opencore-amr", "qtbase", "qtdeclarative", "qtwayland", "libavc1394", "libiec61883", "libraw1394" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/gstreamer-1.0/*.so | wc -l | grep -qE '^[5-9][0-9]$|^1[0-9][0-9]$' && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 souphttpsrc >/dev/null && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 matroskademux >/dev/null && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 pngdec >/dev/null")
  end,
}
