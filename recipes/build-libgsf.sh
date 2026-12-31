#!/bin/sh
# libgsf 1.14.62: autogen (configure.ac needs AX_IS_RELEASE from the
# autoconf-archive macros), then configure without introspection or
# gtk-doc — nemo links the C library, and both optional extras are
# unavailable here (broken g-ir-scanner, gtk-doc not in the index).
set -e

# gtk-doc is not in the index, and autogen.sh calls gtkdocize before
# configure ever sees --disable-gtk-doc (configure.ac also calls
# GTK_DOC_CHECK unconditionally). Stub both halves build-scoped: a
# gtkdocize that drops an empty gtk-doc.make, and a no-op
# GTK_DOC_CHECK for aclocal. Docs stay off either way.
mkdir -p .zeta-bin m4
cat > .zeta-bin/gtkdocize <<'STUB'
#!/bin/sh
# doc/Makefile.am appends to CLEANFILES/EXTRA_DIST with += after
# including this file — automake rejects += before =, so initialize
# what the real gtk-doc.make would have.
printf 'CLEANFILES =\nEXTRA_DIST =\nDISTCLEANFILES =\n' > gtk-doc.make
exit 0
STUB
chmod +x .zeta-bin/gtkdocize
cat > m4/gtk-doc.m4 <<'M4EOF'
AC_DEFUN([GTK_DOC_CHECK], [gtk_doc_installed=false])
M4EOF
export PATH="$PWD/.zeta-bin:$PATH"

NOCONFIGURE=1 ./autogen.sh
./configure --prefix=/usr --disable-static \
  --disable-introspection --disable-gtk-doc
make -j"$(nproc)"
make install DESTDIR="$DESTDIR"
