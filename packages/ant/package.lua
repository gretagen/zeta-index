return {
  name    = "ant",
  version = "1.10.18",
  summary = "Apache Ant build tool (Java)",
  -- Upstream binary distribution, fetched directly from archive.apache.org:
  -- no payload of ours and therefore no upload. sha256 computed from that
  -- tarball.
  url     = "https://archive.apache.org/dist/ant/binaries/apache-ant-1.10.18-bin.tar.gz",
  sha256  = "b45db2fdd76d639301550930d33dd7bc672c9d4fdea0fe8cfd2e6a3518388d59",
  deps    = { "openjdk" },
  -- Same reasoning as openjdk: a self-contained ant tree (bin/ lib/ docs/
  -- manual/ plus LICENSE and friends at depth 1), so strip=1 would trip the
  -- root-file guard and would dump ant.jar into /lib with /docs and /manual
  -- at the filesystem root. Custom binary install instead: unpack into the
  -- work directory, then move the tree to /usr/share/ant and point
  -- /usr/bin/ant at it. bin/ant resolves the symlink first (its
  -- `while [ -h "$PRG" ]` loop) before deriving ANT_HOME, so it finds its
  -- own lib/ correctly.
  install = function(p)
    local r = p.install_root
    p:run("set -e"
      .. "; mkdir -p \"" .. r .. "/usr/share/ant\" \"" .. r .. "/usr/bin\""
      .. "; for e in * .[!.]*; do"
      .. " if [ -e \"$e\" ]; then mv \"$e\" \"" .. r .. "/usr/share/ant/\"; fi; done"
      .. "; ln -sf ../share/ant/bin/ant \"" .. r .. "/usr/bin/ant\"")
  end,
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/share/ant/bin/ant"
      .. " && test -L " .. p.install_root .. "/usr/bin/ant"
      .. " && test -f " .. p.install_root .. "/usr/share/ant/lib/ant.jar"
      -- proves the launcher walks the symlink back to /usr/share/ant and
      -- finds java on PATH
      .. " && " .. p.install_root .. "/usr/bin/ant -version")
  end,
}
