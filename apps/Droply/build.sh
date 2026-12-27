#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=$(../../bin/framework)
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
