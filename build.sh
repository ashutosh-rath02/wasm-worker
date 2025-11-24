#!/bin/bash

# Build for main thread
emcc src/hello.c \
  -o web/hello.js \
  -s EXPORTED_FUNCTIONS='["_add","_heavy_computation"]' \
  -s MODULARIZE=1 \
  -s ENVIRONMENT=web \
  -O3

# Build for Web Worker
emcc src/hello.c \
  -o web/hello-worker.js \
  -s EXPORTED_FUNCTIONS='["_add","_heavy_computation"]' \
  -s MODULARIZE=1 \
  -s ENVIRONMENT=worker \
  -O3

echo "Build complete: web/hello.js (main thread) and web/hello-worker.js (worker)"