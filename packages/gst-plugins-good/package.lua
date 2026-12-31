return {
  name    = "gst-plugins-good",
  version = "1.28.7",
  summary = "GStreamer 'good' plugins (mature, permissive license)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/gst-plugins-good/gst-plugins-good-1.28.7.tar.gz",
  sha256  = "d816bb83a43747f48ba2d37fb1fe24755acc14c83a8a2d1609fbb0a1f0066bba",
  deps    = { "glibc", "gcc", "gstreamer", "gst-plugins-base-libs", "orc", "libpng", "libz", "bzip2", "flac", "libsoup3", "speex", "mpg123", "libvpx", "taglib", "pulseaudio", "gdk-pixbuf", "libjpeg-turbo", "v4l-utils", "libgudev", "gtk3", "cairo", "lame", "nettle", "opencore-amr", "qtbase", "qtdeclarative", "qtwayland", "libavc1394", "libiec61883", "libraw1394" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/gstreamer-1.0/*.so | wc -l | grep -qE '^[5-9][0-9]$|^1[0-9][0-9]$' && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 souphttpsrc >/dev/null && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 matroskademux >/dev/null && GST_PLUGIN_PATH=" .. p.install_root .. "/usr/lib/gstreamer-1.0 gst-inspect-1.0 pngdec >/dev/null")
  end,
}
