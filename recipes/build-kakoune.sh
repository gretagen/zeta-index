#!/bin/sh
# kakoune 2026.05.21: plain POSIX make. version= overrides the
# git-describe fallback (github tag tarballs have no .version file
# and no .git), so the compiled-in version and `kak -version` report
# the real release. The upstream headless suite (test/run) runs
# against src/kak before install — it needs the source tree layout
# (test dirs + share/kak), hence running it pre-install.
set -e

make version=2026.05.21 -j"$(nproc 2>/dev/null || echo 4)"
make test version=2026.05.21
make install PREFIX=/usr DESTDIR="$DESTDIR" version=2026.05.21
