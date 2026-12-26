#!/bin/bash
# Use the project's own OrbitPost artwork, never the user's clipboard or files.
set -euo pipefail
cd "$(dirname "$0")/.."
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
"$kit/bin/build" store/screens.rt build/screens
mkdir -p build/OrbitPost
cp ../../games/OrbitPost/start.png "build/OrbitPost/Home Orbit.png"
cp ../../games/OrbitPost/preview.png "build/OrbitPost/Moon Harbor.png"
echo 'Follow the beacons.' > "build/OrbitPost/Flight notes.txt"
for DD_LANG in en zh; do
  export DD_LANG
  mkdir -p "build/screenshots/$DD_LANG"
  for DD_PAGE in tray shots clips images rename; do
    export DD_PAGE DD_THEME=light
    if [[ $DD_PAGE = images || $DD_PAGE = clips ]]; then export DD_THEME=dark; fi
    build/Droply --preview "$PWD/build/OrbitPost/Home Orbit.png" "$PWD/build/OrbitPost/Moon Harbor.png" "$PWD/build/OrbitPost/Flight notes.txt"
    build/screens "$PWD/build/preview.png" "$PWD/build/icon.png"
    out="build/screenshots/$DD_LANG/$DD_PAGE.jpg"
    sips -s format jpeg -s formatOptions 98 build/screen.png --out "$out" >/dev/null
    sips -g pixelWidth "$out" | grep -q 'pixelWidth: 1440' || { echo "Use a 2x display."; exit 1; }
  done
done
