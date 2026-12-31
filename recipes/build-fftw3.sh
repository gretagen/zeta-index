#!/bin/sh
# fftw3 needs two configure passes: the default builds double precision
# (libfftw3), --enable-float builds single precision (libfftw3f). The
# index payload shipped only the double library, but LMMS hard-requires
# pkg-config fftw3f. Both passes install the same fftw3.h (precision is
# selected at link time), so the second pass simply overwrites it; the
# pkg-config files differ (fftw3.pc vs fftw3f.pc) and both survive.
set -e

jobs=$(nproc 2>/dev/null || echo 4)

# Fortran bindings are off: this host's gfortran fails FFTW's trivial
# probe compile inside the restricted build env, and nothing in the
# index consumes the .f03 modules anyway.
./configure --prefix=/usr --enable-shared --disable-static --enable-threads --disable-fortran
make -j"$jobs"
make install DESTDIR="$DESTDIR"

make distclean

./configure --prefix=/usr --enable-shared --disable-static --enable-threads --disable-fortran --enable-float
make -j"$jobs"
make install DESTDIR="$DESTDIR"
