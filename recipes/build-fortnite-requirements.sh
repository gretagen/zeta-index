#!/bin/sh
# fortnite-requirements 1.1.0: metapackage, README only.
#
# No files besides the doc: every dependency is a real construct and the
# package exists to pull the EAC boot chain in one command. The README
# carries the setup walkthrough because ZETA has no post-install hooks to
# run authorizeuser or flatpak overrides for the user.
set -e

install -Dm644 README \
    "$DESTDIR/usr/share/doc/fortnite-requirements/README"
