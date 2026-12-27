#!/bin/bash
# Fast offline checks. Exercise the actual entry points with tiny stand-in builds.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export PATH="$scratch:$PATH" LOG="$scratch/opened"
cat >"$scratch/open" <<'OPEN'
#!/bin/bash
set -eu
test -d "$1"
echo "$1" >> "$LOG"
OPEN
chmod +x "$scratch/open"
copy="$scratch/Quick Start"
mkdir "$copy"
cp run "$copy/"
for dir in games/BetweenWindows games/MochiTide games/OrbitPost apps/AnotherMe apps/Droply; do
  mkdir -p "$copy/$dir"
  cp "$dir/Run.command" "$copy/$dir/"
  cat >"$copy/$dir/build.sh" <<'BUILD'
#!/bin/bash
set -eu
cd "$(dirname "$0")"
if [[ ${FAIL_BUILD:-} == yes ]]; then exit 1; fi
if [[ ${PWD##*/} == OrbitPost ]]; then
  mkdir -p OrbitPost.app
else
  mkdir -p "build/local/${PWD##*/}.app"
fi
BUILD
  chmod +x "$copy/$dir/build.sh"
done
cd "$scratch"
"$copy/run" --list | grep -F '4) AnotherMe'
if "$copy/run" unknown 2>/dev/null; then exit 1; fi
if FAIL_BUILD=yes "$copy/run" Droply; then exit 1; fi
"$copy/run" --build-only MochiTide
test ! -e "$LOG"
printf '\n' | "$copy/run"
printf '2\n' | "$copy/run"
"$copy/run" orbitpost
"$copy/apps/AnotherMe/Run.command"
"$copy/apps/Droply/Run.command"
diff - "$LOG" <<'EXPECTED'
games/BetweenWindows/build/local/BetweenWindows.app
games/MochiTide/build/local/MochiTide.app
games/OrbitPost/OrbitPost.app
apps/AnotherMe/build/local/AnotherMe.app
apps/Droply/build/local/Droply.app
EXPECTED
if RATTLEKIT="$scratch/missing" "$root/bin/framework" 2>/dev/null; then exit 1; fi
mkdir -p "$copy/bin"
cp "$copy/games/OrbitPost/build.sh" "$copy/bin/build"
test "$(RATTLEKIT="$copy" "$root/bin/framework")" = "$copy"
# A mismatched developer branch must survive automatic resolution.
cp "$root/bin/framework" "$copy/bin/"
git -C "$copy" init -q
git -C "$copy" update-index --add --cacheinfo 160000,1111111111111111111111111111111111111111,vendor/RattleKit
git init -q "$copy/vendor/RattleKit"
git -C "$copy/vendor/RattleKit" -c user.name=Test -c user.email=test@example.org commit --allow-empty -qm test
if RATTLEKIT= "$copy/bin/framework" 2>"$scratch/error"; then exit 1; fi
grep -q 'has local work' "$scratch/error"
echo "Launcher checks passed"
