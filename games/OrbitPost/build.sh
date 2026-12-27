#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=$(../../bin/framework)
mkdir -p build
"$kit/bin/build" --prove --crate-name orbit --proof "Lib.antt=$PWD/engine/proofs/Lib.antt" \
  --work "$PWD/build/proof" -j 4 "$PWD/engine/src/main.rt" "$PWD/build/orbit"
"$kit/bin/build" src/main.rt build/OrbitKit orbit=engine/src/main.rt
build/OrbitKit --test
"$kit/bin/app" build/OrbitKit "OrbitPost.app" io.github.KunPang1.OrbitPost resources/Post.icns
