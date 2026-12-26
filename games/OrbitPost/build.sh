#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
export RATTLE_MAC=${RATTLE_MAC:-$(command -v rattle-mac || true)}
if [[ ! -x "$kit/bin/build" ]]; then
  echo "Missing RattleKit. Run git submodule update --init --recursive or set RATTLEKIT." >&2
  exit 1
fi
if [[ ! -x "$RATTLE_MAC" ]]; then
  echo "Set RATTLE_MAC to the absolute path of rattle-mac." >&2
  exit 1
fi
if [[ ${1:-} == --ui-only && ! -f build/core/build/flight.o ]]; then
  echo "Run ./build.sh once before using --ui-only." >&2
  exit 1
fi
mkdir -p build/core
if [[ ${1:-} != --ui-only ]]; then
  (
    cd build/core
    mkdir -p build
    export RATTLE_PROVE_ARGS="--threads 4"
    "$RATTLE_MAC" ../../engine/orbit.crates -o build/orbit --o3 --work build/work
    python3 ../../export.py
    clang -arch arm64 -mmacosx-version-min=13.0 -O3 -c build/flight.ll -o build/flight.o
  )
fi
export RK_OBJECT="$PWD/build/core/build/flight.o"
"$kit/bin/build" src/main.rt build/OrbitKit
build/OrbitKit --test
"$kit/bin/app" build/OrbitKit "星际邮差 RattleKit.app" io.github.KunPang1.OrbitPost resources/Post.icns
