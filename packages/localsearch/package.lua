return {
  name    = "localsearch",
  version = "3.12.0-1",
  summary = "Desktop search and indexing service, Tracker successor (Arch binary)",
  -- Required by nautilus: its org.freedesktop.Tracker3.Miner.Files
  -- GSettings schema lives only here and nautilus aborts without it.
  -- Deps = the four daemons' link closure plus every index-available
  -- module dependency. Deliberately NOT declared (absent from this
  -- index): gupnp-dlna, libcue, libiptcdata, libmediainfo, libosinfo,
  -- totem-plparser -- their extract modules (media, disc, ISO,
  -- playlist, IPTC) are dlopen plugins and fail soft.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-nemesis/main/localsearch/localsearch-3.12.0-1-x86_64.pkg.tar.zst",
  sha256  = "a0ca07c76e43143f128d1318935f5bd46817970a2b0f29278475d7809a8c87c9",
  deps    = { "glibc", "gcc", "glib", "libdconf", "exempi", "ffmpeg", "giflib",
              "gexiv2", "gst-plugins-base-libs", "gstreamer", "icu", "libexif",
              "libgsf", "libgudev", "libgxps", "libpng", "libseccomp",
              "libstdc++", "libtiff", "libwebp", "libxml2", "libzip",
              "poppler-glib", "tinysparql", "upower" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    local r = p.install_root
    p:run("test -x " .. r .. "/usr/bin/localsearch")
    -- the schema nautilus fatally requires
    p:run("test -f " .. r .. "/usr/share/glib-2.0/schemas/org.freedesktop.Tracker3.Miner.Files.gschema.xml")
    p:run("test -f " .. r .. "/usr/lib/localsearch-3.0/libtracker-extract.so")
    p:run("! ldd " .. r .. "/usr/bin/localsearch 2>/dev/null | grep -q 'not found'")
  end,
}
