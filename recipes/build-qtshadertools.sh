#!/bin/sh
# qtshadertools 6.8.2-2: same source as the original payload, plus one
# include fix.
#
# GCC 16 no longer pulls <cstdint> in transitively, so the bundled glslang
# SPIR-V builder (src/3rdparty/glslang/SPIRV/SpvBuilder.h) fails on
# 'uint32_t has not been declared'. Force-include <cstdint> for the whole
# translation unit set, which is exactly what qtsensors/build.sh already does
# in this tree for the same modern-libstdc++ class of breakage. Chosen over
# patching the bundled header because it needs no sed against a 3rdparty file
# that upstream may reformat.
set -e

jobs=$(nproc 2>/dev/null || echo 4)
cmake -B build \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_INSTALL_LIBDIR=lib \
  -DCMAKE_BUILD_TYPE=Release \
  -DQT_BUILD_TESTS=OFF \
  -DQT_BUILD_EXAMPLES=OFF \
  -DQT_BUILD_BENCHMARKS=OFF \
  -DQT_BUILD_DOCS=OFF \
  -DBUILD_TESTING=OFF \
  -DCMAKE_CXX_FLAGS="-include cstdint"
cmake --build build -j"$jobs"
DESTDIR="$DESTDIR" cmake --install build
