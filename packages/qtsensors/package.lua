return {
  name    = "qtsensors",
  version = "6.12.1-1",
  summary = "Qt 6 sensors (accelerometer/gyroscope...) module",
  -- Was a 6.8.2 source build, moved to Arch's qt6-sensors 6.12.1 for
  -- the private ABI reason described in qtsvg. The Quick bindings and
  -- the QML plugin in this payload link libQt6Qml, so qtdeclarative
  -- stays a dep.
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/qtsensors/qtsensors-6.12.1-1-x86_64.pkg.tar.zst",
  sha256  = "bf27092dc9d416094170fe18331ed8292112fb89878c21fbc8b14ee7cacb2633",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative" },
  archive = { extract_arch_pkg = true },
  test    = function(p)
    p:run("test -e " .. p.install_root .. "/usr/lib/libQt6Sensors.so.6")
  end,
}
