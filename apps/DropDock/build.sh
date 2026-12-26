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
build/DropDock --icon
mode=${1:-local}
"$kit/bin/package" macos.json "$mode"
if [[ "$mode" = local ]]; then
  build/local/DropDock.app/Contents/MacOS/DropDock --check
fi
