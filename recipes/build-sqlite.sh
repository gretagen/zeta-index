#!/bin/sh
# sqlite 3.53.4-4: add the feature set Arch builds with. The one that
# matters for correctness here is column metadata: Qt's QSQLITE driver
# dlopens sqlite3_column_table_name16, which only exists when
# SQLITE_ENABLE_COLUMN_METADATA is compiled in, and without it every
# Qt SQL app (qutebrowser included) dies with "Failed to add database".
# The remaining defines and configure flags mirror Arch's PKGBUILD so
# this build stops diverging from what the rest of the ecosystem ships.
set -e

# Column metadata has no configure switch in the autoconf build (the
# full sqlite-src configure does, this one does not), so it goes in
# CPPFLAGS exactly like Arch does it.
CPPFLAGS="\
  -DSQLITE_ENABLE_COLUMN_METADATA=1 \
  -DSQLITE_ENABLE_UNLOCK_NOTIFY \
  -DSQLITE_ENABLE_DBSTAT_VTAB=1 \
  -DSQLITE_ENABLE_FTS3_PARENTHESIS \
  -DSQLITE_SECURE_DELETE \
  -DSQLITE_ENABLE_STMTVTAB \
  -DSQLITE_ENABLE_STAT4 \
  -DSQLITE_MAX_VARIABLE_NUMBER=250000 \
  -DSQLITE_MAX_EXPR_DEPTH=10000 \
  -DSQLITE_ENABLE_MATH_FUNCTIONS" \
./configure --prefix=/usr --disable-static \
  --fts3 --fts4 --fts5 --rtree --session

# upstream leaves LDFLAGS.libsqlite3.soname empty by default (sqlite.org
# forum post 5a3b44f510df8ded) — set the classic soname so consumers
# do not record absolute-path NEEDED entries.
make -j"$(nproc)" LDFLAGS.libsqlite3.soname="-Wl,-soname,libsqlite3.so.0"
make install DESTDIR="$DESTDIR" LDFLAGS.libsqlite3.soname="-Wl,-soname,libsqlite3.so.0"
