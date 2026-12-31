#!/bin/sh
# 7zip 26.03: mirror Arch's build — x64 assembly through uasm (MY_ASM),
# five components, then their package() layout: binaries under
#/usr/lib/7zip with sh wrappers in /usr/bin. No brace expansion in
# POSIX sh, so the component list is spelled out.
set -e

for component in Bundles/Alone Bundles/Alone7z Bundles/Format7zF Bundles/SFXCon UI/Console; do
  # CFLAGS_WARN_WALL drops -Werror: gcc 16 flags HandlerCont.cpp's
  # operator new usage (-Wmismatched-new-delete) as an error, and that
  # warning did not exist when 26.03 was released. The override rides
  # on the make command line, which beats the makefile's own assign.
  make -C "CPP/7zip/$component" -f ../../cmpl_gcc.mak \
    PLATFORM=x64 IS_X64=1 MY_ASM=uasm USE_ASM=1 \
    LFLAGS_STRIP= \
    CFLAGS_WARN_WALL="-Wall -Wextra" \
    CC="gcc ${CPPFLAGS:-} ${CFLAGS:-} ${LDFLAGS:-}" \
    CXX="g++ ${CPPFLAGS:-} ${CXXFLAGS:-} ${LDFLAGS:-}"
done

install -Dt "$DESTDIR/usr/lib/7zip" \
  CPP/7zip/Bundles/Alone/b/g/7za \
  CPP/7zip/Bundles/Alone7z/b/g/7zr \
  CPP/7zip/Bundles/Format7zF/b/g/7z.so \
  CPP/7zip/UI/Console/b/g/7z
install -D CPP/7zip/Bundles/SFXCon/b/g/7zCon "$DESTDIR/usr/lib/7zip/7zCon.sfx"

for prog in 7za 7zr 7z; do
  printf '#!/bin/sh\nexec /usr/lib/7zip/%s "$@"\n' "$prog" \
    | install -D /dev/stdin "$DESTDIR/usr/bin/$prog"
done

install -Dm644 DOC/License.txt "$DESTDIR/usr/share/licenses/7zip/License.txt"
install -Dm644 DOC/unRarLicense.txt "$DESTDIR/usr/share/licenses/7zip/unRarLicense.txt"
