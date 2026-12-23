return {
  name    = "kate",
  version = "25.12.4",
  summary = "KDE advanced text editor",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/kate/kate-25.12.4.tar.gz",
  sha256  = "a6139c3132cebbc072ee639efd866db872e2a8517b4fba452d14bfc0685cb0dd",
  deps    = { "glibc", "gcc", "qtbase", "qtdeclarative", "karchive", "kbookmarks", "kconfig", "kcoreaddons", "kcrash", "kdbusaddons", "kguiaddons", "ki18n", "kiconthemes", "kio", "knewstuff", "ktexteditor", "kuserfeedback", "kwidgetsaddons", "kwindowsystem" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/kate && test -x " .. p.install_root .. "/usr/bin/kwrite && find " .. p.install_root .. "/usr -name 'libkateprivate.so*' | grep -q .")
  end,
}
