#!/bin/sh
# gnome-control-center 51.1: plain meson, plus RPATH hygiene.
#
# Some dependency .pc files (samba ndr/netapi, poppler) point at
# /usr/lib64, so meson records RPATH=/usr/lib64 on the binary. That
# directory held an orphaned GLib 2.88 stack (no construct owns it),
# which the RPATH made win over the real GLib 2.90 -- libgtk-4 then
# failed with "undefined symbol g_timeout_source_new_ns" at every
# start. The orphan is gone system-side; stripping the RPATH here
# makes the binary immune to anything else landing in lib64 later.
set -e

meson setup build --prefix=/usr --buildtype=release --libdir=/usr/lib \
      --wrap-mode=nodownload -Dtests=false -Ddocumentation=false -Dsnap=false
ninja -C build
env DESTDIR="$DESTDIR" ninja -C build install

# Drop every RPATH/RUNPATH meson recorded. patchelf errors harmlessly
# on non-ELF files (scripts, .desktop, schemas), hence the guard.
find "$DESTDIR" -type f | while read -r f; do
  patchelf --remove-rpath "$f" 2>/dev/null || true
done
