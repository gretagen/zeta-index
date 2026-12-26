#!/bin/sh
# uasm 2.63: mirror Arch's build (GCC-64 makefile). Arch applies
# repro-date.patch and fills @COMMIT_DATE@ from `git show`; the release
# tarball has no .git, so the date is the tag commit timestamp taken
# from the tarball mtime of H/msgdef.h (2026-12-19).
set -e

cat > repro-date.patch <<'PATCH'
--- a/H/msgdef.h
+++ b/H/msgdef.h
@@ -8,7 +8,7 @@
 */
 pick( MSG_USAGE,              "usage: UASM [ options ] filelist [@env_var]\n" "Run \"Uasm -?\" or \"Uasm -h\" for more info\n" )
 pick( MSG_ASSEMBLY_RESULTS,   "%s: %lu lines, %u passes, %u ms, %u warnings, %u errors" )
-pick( MSG_UASM,               "UASM v" _UASM_VERSION_ ", " __DATE__ ", Masm-compatible assembler.\n" )
+pick( MSG_UASM,               "UASM v" _UASM_VERSION_ ", @COMMIT_DATE@, Masm-compatible assembler.\n" )
 pick( MSG_UASM2,              "Portions Copyright (c) 1992-2002 Sybase, Inc. All Rights Reserved.\n" "Source code is available under the Sybase Open Watcom Public License.\n" )
 pick( MSG_ERROR_PREFIX,       "Error" )
 pick( MSG_WARNING_PREFIX,     "Warning" )
PATCH
patch -p1 < repro-date.patch
sed -e 's/@COMMIT_DATE@/Dec 19 2026/' -i H/msgdef.h

make -f Makefile-Linux-GCC-64.mak

install -vDm755 GccUnixR/uasm "$DESTDIR/usr/bin/uasm"
cat > uasm-nocolor <<'SH'
#!/usr/bin/env sh
# SPDX-License-Identifier: CC-BY-SA-3.0
# strip ANSI colour codes from text-stream
# source: https://superuser.com/a/380778
/usr/bin/uasm "$@" | sed 's/\x1b\[[0-9;]*m//g'
SH
install -vDm755 uasm-nocolor "$DESTDIR/usr/bin/uasm-nocolor"

install -vDm644 -t "$DESTDIR/usr/share/doc/uasm" Readme.txt History.txt README.md
mkdir -p "$DESTDIR/usr/share/doc/uasm/Doc"
cp -r Doc/. "$DESTDIR/usr/share/doc/uasm/Doc/"
install -vDm644 License.txt "$DESTDIR/usr/share/licenses/uasm/License.txt"
