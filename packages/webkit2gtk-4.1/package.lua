return {
  name    = "webkit2gtk-4.1",
  version = "2.52.6-2",
  summary = "Web browser engine library (GTK3 + soup3, built from source)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/webkit2gtk-4.1/webkit2gtk-4.1-2.52.6-2.tar.gz",
  sha256  = "5f6221d814d0559264bdb6c369bd99fb41dab90bfed4a042a92dd765b4fd6e13",
  -- glib-networking stated, not derived (see libsoup3): libwebkit2gtk calls
  -- g_tls_backend_get_default() itself, so https dies without it even though
  -- libsoup3 already pulls it. GIO modules are dlopened and in no NEEDED list.
  -- gst-plugins-good is stated, not derived, for the same reason as
  -- glib-networking: WebKit loads GStreamer plugins by name through
  -- gst_element_factory_make(), so they appear in no NEEDED list and
  -- closure.verify cannot see them. Four elements WebKit's own binary
  -- references were missing on this host and all four live in this one
  -- package -- autoaudiosink (autodetect), matroskademux (matroska),
  -- qtdemux (isomp4) and vp8dec/vp9dec (vpx) -- which is why every
  -- media-heavy page logged "GStreamer element autoaudiosink not found"
  -- and followed it with a GLib-GObject-CRITICAL in the WebProcess.
  -- gst-plugins-base-libs and gst-plugins-bad-libs are already declared
  -- and do cover the rest of WebKit's set (glupload, glcolorconvert,
  -- h264parse, playbin, typefind, uridecodebin).
  deps    = { "at-spi2-core", "cairo", "enchant", "fontconfig", "freetype", "gdk-pixbuf", "glib", "glib-networking", "gstreamer", "gst-plugins-base-libs", "gst-plugins-bad-libs", "gst-plugins-good", "gtk3", "harfbuzz", "harfbuzz-icu", "hyphen", "icu", "lcms2", "libavif", "libdrm", "libepoxy", "libgcrypt", "libjxl", "libmanette", "libpng", "libseccomp", "libsecret", "libsoup3", "libtasn1", "libwebp", "libX11", "libxml2", "libxslt", "pango", "sqlite", "woff2", "xdg-dbus-proxy", "libz", "libyuv", "hidapi", "bubblewrap", "mesa-drivers" },
  archive = { strip = 1 },
  test = function(p)
    p:run("ls " .. p.install_root .. "/usr/lib/libwebkit2gtk-4.1.so* | grep -q . && readelf -d " .. p.install_root .. "/usr/lib/libwebkit2gtk-4.1.so.0 | grep -q libicui18n.so.79 && test -x " .. p.install_root .. "/usr/lib/webkit2gtk-4.1/WebKitWebProcess && ls " .. p.install_root .. "/usr/share/gir-1.0/WebKit2-4.1.gir | grep -q .")
  end,
}
