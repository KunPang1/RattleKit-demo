#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
if [[ ! -x "$kit/bin/build" ]]; then
  echo "Missing RattleKit. Run git submodule update --init --recursive or set RATTLEKIT." >&2
  exit 1
fi
"$kit/bin/build" src/main.rt build/Droply
build/Droply --icon
build/Droply --check build/icon.png
mode=${1:-local}
"$kit/bin/package" macos.json "$mode"
if [[ "$mode" = local ]]; then
  build/local/Droply.app/Contents/MacOS/Droply --check
elif [[ "$mode" = development ]]; then
  "build/development/Droply Dev.app/Contents/MacOS/Droply" --check
fi
