#!/bin/sh
# build-yaml-cpp.sh -- 0.8.0 does not compile with GCC 13+:
# src/emitterutils.cpp uses uint16_t/uint32_t without including
# <cstdint>, which newer libstdc++ no longer pulls in transitively, and
# the cascade of errors ends in a bogus std::pair return. Patch, then the
# normal cmake flow.
set -e

if ! grep -q "#include <cstdint>" src/emitterutils.cpp; then
  sed -i '0,/#include/{s//#include <cstdint>\n#include/}' src/emitterutils.cpp
fi

cmake -B build -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_LIBDIR=lib -DBUILD_TESTING=OFF \
      -DYAML_CPP_BUILD_TESTS=OFF -DYAML_CPP_BUILD_TOOLS=OFF \
      -DYAML_BUILD_SHARED_LIBS=ON
cmake --build build -j"$(nproc)"
env DESTDIR="$DESTDIR" cmake --install build
