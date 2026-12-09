#!/bin/sh
# xcb metapackage: stage the marker doc. The package's real content is its
# dependency closure (the XCB protocol, core library and utility libs).
set -e

install -Dm644 README "$DESTDIR/usr/share/doc/xcb/README"
