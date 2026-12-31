return {
  name    = "libreoffice",
  version = "26.2.5.2-2",
  summary = "LibreOffice office suite (built from source)",
  url     = "https://github.com/gretagen/zeta-providence/releases/download/large-artifacts/libreoffice-26.2.5.2-2.tar.gz",
  sha256  = "6dd614e392e0b168f46fe705ee01dab5bd4110f273bb9ca878c6b2190551598c",
  deps    = { "glibc", "liblangtag", "libXrender", "libXext", "libX11", "libdconf", "libxml2", "libxslt", "curl", "dbus", "expat", "fontconfig", "freetype", "glib", "gst-plugins-base-libs", "gstreamer", "icu", "lcms2", "libjpeg-turbo", "libpng", "libtiff", "libwebp", "python", "nss", "poppler", "libz", "openjdk" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/soffice && test -f " .. p.install_root .. "/usr/lib/libreoffice/program/soffice.bin && ! test -e " .. p.install_root .. "/gid_Module_Root && ! find " .. p.install_root .. " -type l -lname '/*' | grep -q . && grep -q '^Exec=libreoffice ' " .. p.install_root .. "/usr/lib/libreoffice/share/xdg/writer.desktop && ! grep -rlaE 'libicu[a-z]*\\.so\\.78|libboost_locale' " .. p.install_root .. "/usr/lib/libreoffice")
  end,
}
