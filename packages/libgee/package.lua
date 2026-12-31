return {
  name    = "libgee",
  version = "0.20.8",
  summary = "GObject collection framework (gee-0.8, Vala bindings)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/libgee/libgee-0.20.8.tar.gz",
  sha256  = "b97d2e0ec6c0fa5ffc51579dde942dbed19c251f2e5cbae92e447e767030ae31",
  deps    = { "glibc", "glib" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/lib/libgee-0.8.so && test -f " .. p.install_root .. "/usr/lib/libgee-0.8.so.2 && test -f " .. p.install_root .. "/usr/lib/pkgconfig/gee-0.8.pc && test -f " .. p.install_root .. "/usr/share/vala/vapi/gee-0.8.vapi && test -f " .. p.install_root .. "/usr/lib/girepository-1.0/Gee-0.8.typelib && grep -q 'Version: 0.20.8' " .. p.install_root .. "/usr/lib/pkgconfig/gee-0.8.pc && grep -q 'namespace Gee' " .. p.install_root .. "/usr/share/vala/vapi/gee-0.8.vapi")
  end,
}
