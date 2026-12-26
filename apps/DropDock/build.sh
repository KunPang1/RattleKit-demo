#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
kit=${RATTLEKIT:-"$PWD/../../vendor/RattleKit"}
if [[ ! -x "$kit/bin/build" ]]; then
  echo "Missing RattleKit. Run git submodule update --init --recursive or set RATTLEKIT." >&2
  exit 1
fi
unset RK_OBJECT
"$kit/bin/build" src/main.rt build/DropDock
build/DropDock --check
mkdir -p build/DropDock.iconset resources
build/DropDock --icon
for size in 16 32 128 256 512; do
  for scale in 1 2; do
    suffix=""
    if [[ $scale = 2 ]]; then suffix="@2x"; fi
    sips -Z "$((size*scale))" build/icon.png --out "build/DropDock.iconset/icon_$size"x"$size$suffix.png" >/dev/null
  done
done
iconutil -c icns build/DropDock.iconset -o resources/DropDock.icns
"$kit/bin/app" build/DropDock DropDock.app io.github.KunPang1.DropDock resources/DropDock.icns
