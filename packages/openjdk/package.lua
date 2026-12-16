return {
  name    = "openjdk",
  version = "21.0.13.1",
  summary = "Eclipse Temurin JDK 21 LTS (java, javac, jar)",
  -- Fetched straight from Adoptium, the same way llvm-mingw points at its
  -- upstream release: nothing of ours is hosted, so no payload of ours and
  -- no upload. sha256 is Adoptium's own published checksum for this asset.
  url     = "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jdk_x64_linux_hotspot_21.0.13.1_2.tar.gz",
  sha256  = "bb8a93f9ae6e7a693b2b721e85dbeff26ae1a77447985a8d7afcdd9c7cf6222e",
  -- The closure verdict over the JDK's own ELF files. libdl/libpthread/libm/
  -- librt/ld-linux all come from glibc; libX11/libXext/libXi/libXrender/
  -- libXtst from the X stack (libawt_xawt, libjawt); libasound from
  -- libjsound. libfreetype.so is deliberately absent: libfontmanager NEEDs
  -- it but carries RPATH $ORIGIN and the JDK bundles its own copy at
  -- lib/libfreetype.so, so ldd resolves it inside the JVM directory and the
  -- system freetype package is never involved.
  deps    = { "glibc", "libstdc++", "libgcc", "libX11", "libXext", "libXi",
              "libXrender", "libXtst", "alsa-lib" },
  -- Custom binary install, not `archive = { strip = 1 }`. The tarball is a
  -- self-contained JDK directory -- bin/ lib/ conf/ legal/ man/ include/
  -- jmods/ release side by side, plus NOTICE and friends at depth 1 -- so
  -- strip=1 would (a) trip archive's root-file guard on those depth-1 files
  -- and (b) land lib/modules at /lib/modules, which on this host is a
  -- symlink to /usr/lib64/modules, the real kernel module directory, while
  -- also scattering /conf /legal /man /include across the filesystem root.
  --
  -- `install` as the only strategy unpacks with strip=0 (exempt from that
  -- guard) into the work directory, cds into the single top-level directory
  -- and hands us a hook. Everything is then moved into a proper JVM layout
  -- under /usr/lib/jvm, with only the launchers exposed through /usr/bin --
  -- where every distribution puts them. The symlinks are safe: the JDK
  -- resolves them through /proc/self/exe before deriving java.home.
  install = function(p)
    local r = p.install_root
    local jvm = r .. "/usr/lib/jvm/temurin-21.0.13.1"
    p:run("set -e"
      .. "; mkdir -p \"" .. jvm .. "\" \"" .. r .. "/usr/bin\""
      .. "; for e in * .[!.]*; do"
      .. " if [ -e \"$e\" ]; then mv \"$e\" \"" .. jvm .. "/\"; fi; done")
    p:run("set -e"
      .. "; for t in java javac jar javadoc javap jdeps jcmd jinfo jmap jps"
      .. " jstack jstat jdb jfr jshell keytool native2ascii rmiregistry"
      .. " serialver jpackage jlink; do"
      .. " if [ -e \"" .. jvm .. "/bin/$t\" ]; then"
      .. " ln -sf \"../lib/jvm/temurin-21.0.13.1/bin/$t\" \""
      .. r .. "/usr/bin/$t\"; fi; done")
  end,
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/javac"
      .. " && test -x " .. p.install_root .. "/usr/bin/java"
      .. " && test -d " .. p.install_root .. "/usr/lib/jvm/temurin-21.0.13.1/lib"
      -- the two guards that make the relocation meaningful: nothing may be
      -- left at the filesystem root, above all not a file at lib/modules
      .. " && ! test -e " .. p.install_root .. "/lib/modules"
      .. " && ! test -e " .. p.install_root .. "/conf"
      -- and the toolchain has to actually run, not merely exist
      .. " && " .. p.install_root .. "/usr/bin/javac -version")
  end,
}
