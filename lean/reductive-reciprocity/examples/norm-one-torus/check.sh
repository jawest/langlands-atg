#!/usr/bin/env bash
set -euo pipefail
math=$(cd "${1:?Pass the path to a built mathlib checkout}" && pwd)
lean=${LEAN_BIN:-lean}
pin=c44e0c8ee63ca166450922a373c7409c5d26b00b
test "$(git -C "$math" rev-parse HEAD)" = "$pin"
test -f "$math/.lake/build/lib/lean/Mathlib/Algebra/Group/Basic.olean"
deps="$math/.lake/packages"
if [[ "$(basename "$(dirname "$math")")" == packages ]]; then
  deps=$(dirname "$math")
fi
export LEAN_PATH="$math/.lake/build/lib/lean"
for lib in "$deps"/*/.lake/build/lib/lean; do
  if [[ -d "$lib" ]]; then LEAN_PATH="$LEAN_PATH:$lib"; fi
done
version=$("$lean" --version)
[[ "$version" == *"version 4.19.0,"* ]]
echo "$version"
echo "Mathlib $pin"
out=$("$lean" -j1 -DwarningAsError=true "$(dirname "$0")/NormOne.lean")
printf '%s\n' "$out"
for name in cocycle cyclic global_nontrivial; do
  expected='[propext]'
  if [[ "$name" == global_nontrivial ]]; then expected='[propext, Quot.sound]'; fi
  grep -Fx "'NormOne.$name' depends on axioms: $expected" <<<"$out" >/dev/null
done
echo "Audit passed."
