#!/bin/sh
# cython 3.3.1: build the compiler and its C extensions, stage them into
# site-packages, then add the command line tools that setup.py install
# silently drops.
#
# The first line is upstream's own recommended install path, and it
# reproduces exactly the payload this package has always shipped, 592
# files compared set-for-set and equal. --root stages instead of writing
# to /, --prefix=/usr puts purelib at /usr/lib/python3.14/site-packages,
# and --optimize is additive rather than a replacement: it byte-compiles
# at -O0 as usual and then again at -O1. That second pass is what
# produces the .pyc and .opt-1.pyc pairs in the manifest, and dropping
# the flag would halve the precompiled bytecode and leave `python -O` to
# recompile every module on first import.
#
# Why usr/bin/ was empty, which is the defect being fixed here. setup.py
# puts the three console scripts into entry_points when setuptools is
# importable, and sets scripts to an empty list in that same branch, so
# entry_points is the only mechanism that can install anything. But
# setuptools 84 hands entry_points to its vendored _distutils
# Distribution, which rejects it as an unknown distribution option and
# discards it, so no wrappers are ever generated. The build log shows
# that warning, and the result was a fully working library with no
# command at all: import Cython worked, cython did not exist.
#
# The three scripts installed below are upstream's own fallback for this
# case, they are what the distutils branch of setup.py installs when
# setuptools is absent. They reach the same callables the published
# entry_points name. bin/cython calls main(command_line = 1) and
# setuptools_main() is defined as a one line wrapper returning exactly
# that call, bin/cythonize and bin/cygdb import Cython.Build.Cythonize
# and Cython.Debugger.Cygdb directly, the same functions the entry
# points point at. So this is not a stand-in implementation, it is the
# same one reached by another route, and a real compile was checked
# against the staged copy before this script was written.
#
# cython3 is a zeta addition, not upstream's: 3.3.1 declares no such
# script anywhere in the sdist or in the wheel's entry_points.txt. It
# exists because build systems probe for cython3 before cython, both
# autoconf's AC_PATH_PROGS and meson's find_program list it first, and a
# relative symlink costs nothing to keep. It is a plain alias, so it
# cannot drift from the real command.
set -e

python3 setup.py install --root="$DESTDIR" --prefix=/usr --optimize=1

install -Dm755 bin/cython    "$DESTDIR/usr/bin/cython"
install -Dm755 bin/cythonize "$DESTDIR/usr/bin/cythonize"
install -Dm755 bin/cygdb     "$DESTDIR/usr/bin/cygdb"
ln -sfn cython "$DESTDIR/usr/bin/cython3"
