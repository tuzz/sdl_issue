#!/bin/bash

if [ ! -d "build/sdl3_debug" ]; then
  git submodule update --init
  cmake -S vendor/SDL3 -B build/sdl3_debug -DSDL_SHARED=ON -DSDL_STATIC=OFF -DCMAKE_BUILD_TYPE=Debug
  cmake --build build/sdl3_debug
fi

clang main.c -isystem vendor/SDL3/include -Lbuild/sdl3_debug -lSDL3 -Wl,-rpath,build/sdl3_debug
