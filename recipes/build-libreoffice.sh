#!/bin/sh
# LibreOffice 26.2.5.2, built from the TDF core tarball against this
# host's toolchain: system icu 79 instead of the icu 78 the deliverance
# .deb was linked against, and LibreOffice's own bundled Boost instead of
# the system libboost_locale.so.1.92.0 nothing in this index ships.
set -e

BASE="https://download.documentfoundation.org/libreoffice/src/26.2.5"
JAVA_HOME="/usr/lib/jvm/temurin-21.0.13.1"
ANT_HOME="/usr/share/ant"
export JAVA_HOME ANT_HOME
export PATH="$JAVA_HOME/bin:$PATH"

# Same host quirk as build-enchant.sh: this machine keeps a handful of .pc
# files in /usr/lib64/pkgconfig while pkg-config's built-in path is only
# "/usr/lib/pkgconfig:/usr/share/pkgconfig". fontconfig's check pulls in
# freetype2, whose Requires.private lists zlib, so configure died with
#   Package 'zlib', required by 'freetype2', not found
# before it reached a single feature test. PKG_CONFIG_PATH is searched
# *before* the built-in path rather than instead of it, so lib64 is
# reached and everything in /usr/lib still resolves as before.
export PKG_CONFIG_PATH=/usr/lib64/pkgconfig

# LibreOffice's configure looks for an executable named `meson.py` first and
# otherwise runs `python /usr/bin/meson`. This host's meson package ships a
# shell launcher at /usr/bin/meson that execs python3 on
# /usr/lib/meson/meson.py, so python parses shell and dies with
#   File "/usr/bin/meson", line 2: here=$(CDPATH= cd ...) SyntaxError
# Put the real entry point on PATH as meson.py; the launcher stays intact
# for anything that invokes `meson` normally.
MESON_BIN="${TMPDIR:-/tmp}/zeta-meson-bin"
mkdir -p "$MESON_BIN"
ln -sf /usr/lib/meson/meson.py "$MESON_BIN/meson.py"
export PATH="$MESON_BIN:$PATH"

# The core tarball ships without dictionaries, help and translations, and
# LibreOffice would fetch those itself during `make` with no checksum at
# all. Fetch and pin them here instead. All four archives share the
# top-level directory name libreoffice-26.2.5.2/, so unpacking into the
# parent merges them into this tree -- which is where the build looks for
# dictionaries/, helpcontent2/ and translations/.
fetch_merge() {
  name="$1"
  sha="$2"
  f="external/tarballs/$name"
  mkdir -p external/tarballs
  if [ ! -f "$f" ]; then
    curl -L --fail --show-error -sS -o "$f.part" "$BASE/$name"
    mv "$f.part" "$f"
  fi
  echo "$sha  $f" | sha256sum -c -
  tar -xJf "$f" -C ..
}
fetch_merge libreoffice-dictionaries-26.2.5.2.tar.xz \
  81f70748287ae25e4b142b3aa5b595daec3d61dad03eb1453cdb35ff837909e3
fetch_merge libreoffice-help-26.2.5.2.tar.xz \
  73fbe02eb53408e11121da9a170bc4a9c2250b5baaa8851c65b3f70e88841703
fetch_merge libreoffice-translations-26.2.5.2.tar.xz \
  44f1dbdefe0dab21293297cacb8af8d6a7bece4ce95ded7f25c24837bd067fb7

# Two fixes BLFS applies to this exact release. Both are guarded: a file
# that is not there must not abort the build before we learn why, and a
# sed that matches nothing is a no-op.
if [ -f writerperfect/Library_wpftdraw.mk ]; then
  # writerperfect's link line names icuuc but not zlib, so the object comes
  # out with unresolved zlib symbols.
  sed -i '/icuuc \\/a zlib\\' writerperfect/Library_wpftdraw.mk
fi
if [ -f Makefile.in ]; then
  # distro-install-file-lists is not generated in this tree, and the
  # install target fails on it.
  sed -i '/distro-install-file-lists/d' Makefile.in
fi

# --enable-release-build is the switch that matters for how this is
# identified: configure defaults PRODUCTNAME to LibreOffice but appends
# "Dev" unless release-build is on, and create_tree.sh turns that into
# desktop entries with Exec=libreofficedev26.2 -- a binary nothing
# installs, so every menu entry would be dead on arrival -- plus
# Name=LibreOfficeDev Writer. The flag is orthogonal to symbols,
# debug info and optimization (configure says so), so it costs nothing.
# --with-product-name pins the name explicitly on top of that.
# No --with-system-libs: that flag turns on every --with-system-* switch
# including --with-system-boost, and bundled Boost is the point -- it is
# compiled in statically, so no libboost_locale.so.1.92.0 reaches NEEDED.
# TLS defaults to NSS (see configure --help), which is already a dep.
# --with-system-icu is the one switch that matters for the payload: without
# it LibreOffice builds its own ICU as an ExternalProject and the payload
# ends up pinned to whatever soname that copy ships, which is exactly how
# the deliverance .deb came to need libicuuc.so.78. With it, the build
# links this host's icu 79 and the icu soname stops being something we
# have to track.
# --without-junit drops only JUnit-based tests (configure says so itself
# and calls them "not relevant in the --without-java case"); Java stays
# on, and there is no junit package in this index to satisfy the default.
./configure \
  --prefix=/usr \
  --libdir=/usr/lib \
  --with-jdk-home="$JAVA_HOME" \
  --with-ant-home="$ANT_HOME" \
  --with-product-name=LibreOffice \
  --enable-release-build \
  --with-system-icu \
  --with-myspell-dicts \
  --without-junit

if [ -z "$DESTDIR" ]; then
  echo "DESTDIR is not set; refusing to build" >&2
  exit 1
fi
# zeta hands DESTDIR to the entire script, but LibreOffice only wants it
# for `make install`. Its install-gdb-printers target prepends DESTDIR to
# an absolute instdir argument while the mkdir two lines above it does not,
# so with DESTDIR set the target looks for
#   $DESTDIR/home/.../instdir
# which nobody created, and `make` dies with "directory ... does not exist".
# Mirror what zeta's own autotools path does: build with a clean
# environment, export DESTDIR only for the install step.
DESTDIR_SAVE="$DESTDIR"
unset DESTDIR

# -j8 rather than -j16: a handful of LibreOffice translation units (sc, sw)
# run to several GB of RSS each, and sixteen of them in flight would push a
# 30 GB box into the OOM killer halfway through an hour-long build.
make -j8

# Hand DESTDIR back for the install and everything after it. It has to be
# exported rather than prefixed onto the make invocation: a one-shot
# `DESTDIR=... make install` scopes the variable to that single command, so
# the gid cleanup and the symlink rewrite below would then run with an empty
# $DESTDIR -- `rm -f /gid_Module_*` matching nothing and `find "" -type l`
# producing no input -- and the payload would ship37 bookkeeping files at
# the filesystem root with absolute symlinks zeta refuses to commit.
export DESTDIR="$DESTDIR_SAVE"

make install

# LO's FHS entry points -- /usr/bin/soffice, the lo*/libreoffice wrappers,
# the man links and the .desktop files -- come from
# bin/distro-install-desktop-integration, which only runs from the
# `distro-pack-install` target. That target would also run
# distro-install-clean-up, which strips every help localization outside
# WITH_LANG_LIST (unset here, i.e. all of them, the opposite of what this
# payload is for) and distro-install-sdk, a no-op without --enable-odk.
# So run just the one script, through make so config_host.mk's exports
# (SRC_ROOT, SRCDIR, BINDIR, INSTALLDIR, PREFIXDIR, ...) reach it.
# Appended to Makefile.in as well as Makefile so a config.status
# regeneration cannot drop the target.
FHS_RULE='
zeta-fhs:
	./bin/distro-install-desktop-integration
'
printf '%s' "$FHS_RULE" >> Makefile.in
printf '%s' "$FHS_RULE" >> Makefile
make zeta-fhs

# LO writes its packaging bookkeeping straight into $DESTDIR: 37
# gid_Module_* file lists. Committing them would scatter them across /.
rm -f "$DESTDIR"/gid_Module_*

# create_tree.sh writes every desktop entry as an absolute symlink into
# /usr/lib/libreoffice/share/xdg, and distro-install-desktop-integration
# does the same for /usr/bin/soffice and /usr/bin/libreoffice. Zeta's
# commit rejects absolute targets outright (path.symlink_escapes), and an
# absolute link would also make `test -x $DESTDIR/usr/bin/soffice` resolve
# against the host instead of the stage. Rewrite them relative to their
# own directory; realpath -m keeps them inside the stage without
# dereferencing anything.
find "$DESTDIR" -type l | while IFS= read -r link; do
  target=$(readlink "$link")
  case "$target" in
    /*) rel=$(realpath -m --relative-to="$(dirname "$link")" "$DESTDIR$target")
        ln -sfn "$rel" "$link" ;;
  esac
done
