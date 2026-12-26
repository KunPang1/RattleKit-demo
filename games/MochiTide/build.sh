#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
mkdir -p build
"$kit/bin/build" src/main.rt build/MochiTide
build/MochiTide --test
build/MochiTide --icon
if ! sips -g pixelWidth build/icon.png | grep -q 'pixelWidth: 1024'; then
  sips -z 1024 1024 build/icon.png >/dev/null
fi
"$kit/bin/package" macos.json local
build/local/MochiTide.app/Contents/MacOS/MochiTide --test
ditto -c -k --keepParent build/local/MochiTide.app build/MochiTide-1.0.0-macOS-arm64.zip
