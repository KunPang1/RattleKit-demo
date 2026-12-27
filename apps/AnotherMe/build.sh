#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
mkdir -p build
"$kit/bin/build" src/main.rt build/AnotherMe
build/AnotherMe --test
build/AnotherMe --icon
if ! sips -g pixelWidth build/icon.png | grep -q 'pixelWidth: 1024'; then
  sips -z 1024 1024 build/icon.png >/dev/null
fi
"$kit/bin/package" macos.json local
build/local/AnotherMe.app/Contents/MacOS/AnotherMe --test
ditto -c -k --norsrc --noextattr --noacl --keepParent build/local/AnotherMe.app build/AnotherMe-1.0.0-macOS-arm64.zip
