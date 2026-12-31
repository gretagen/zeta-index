return {
  name    = "ani-cli",
  version = "5.2",
  summary = "CLI to browse and watch anime (shell script)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/ani-cli/ani-cli-5.2.tar.gz",
  sha256  = "3e660c4ee2b0da63f694033df470592f94959f47f6cae6e42c10afb04b594e75",
  deps    = { "grep", "sed", "curl", "mpv", "ffmpeg", "fzf" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/ani-cli && test -f " .. p.install_root .. "/usr/share/man/man1/ani-cli.1 && head -1 " .. p.install_root .. "/usr/bin/ani-cli | grep -q '/bin/'")
  end,
}
