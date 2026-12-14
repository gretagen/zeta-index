#!/bin/sh
# glm keeps its headers at the repository root (glm/), not under include/.
# Header-only, so there is no configure step to run: copy the tree into the
# stage and drop the build file that travels with it.
set -e
mkdir -p "$DESTDIR/usr/include"
cp -r glm "$DESTDIR/usr/include/"
rm -f "$DESTDIR/usr/include/glm/CMakeLists.txt"
