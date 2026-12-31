#!/bin/sh
# lua-filesystem 1.9.0: upstream Makefile driven with luajit's include
# dir (config defaults to /usr/include/lua5.1, which doesn't exist
# here — luajit headers live in /usr/include/luajit-2.1). The module
# is built as Lua 5.1 ABI, so the upstream test suite runs under
# luajit, not the lua5.4 `lua` that config's test target would pick.
# DESTDIR is exported by zeta-makepkg.
set -e

make lib LUA_INC="-I/usr/include/luajit-2.1"
LUA_CPATH=./src/?.so luajit tests/test.lua
make install DESTDIR="$DESTDIR" LUA_LIBDIR=/usr/lib/lua/5.1
