#!/usr/bin/env bash
# Replay: build everything, audit axioms, scan sources.  Run from lean/inner-gl.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")"
test "$(cat lean-toolchain)" = "leanprover/lean4:v4.34.1"
# 1. no escape hatches in our sources
if grep -rnwE 'sorry|admit|native_decide|axiom' InnerGLCore InnerGLInterface InnerGLTest \
    InnerGLCore.lean InnerGLInterface.lean InnerGLTest.lean | grep -v '^\S*:[0-9]*:\s*--' \
    | grep -vE '#print axioms|Axiom audit|`sorryAx`|no `native_decide`|is an `axiom`|`axiom`'; then
  echo "FAIL: forbidden token in sources"; exit 1
fi
# 2. build all three libraries (regression proofs run inside the build)
lake build InnerGLCore InnerGLInterface InnerGLTest
# 3. axiom audit
out=$(lake env lean InnerGLTest/Axioms.lean 2>&1) || { echo "$out"; echo "FAIL: axiom audit did not elaborate"; exit 1; }
n=$(grep -c "depends on axioms\|does not depend on any axioms" <<<"$out" || true)
expected=$(grep -c '^#print axioms' InnerGLTest/Axioms.lean)
# a missing or renamed declaration prints an error instead of an axiom line
if grep -qiE "error|unknown (constant|identifier)" <<<"$out"; then echo "$out"; echo "FAIL: audit errors (missing declaration?)"; exit 1; fi
if [ "$n" -ne "$expected" ]; then echo "FAIL: audited $n of $expected expected declarations"; exit 1; fi
if grep -q "sorryAx" <<<"$out"; then echo "FAIL: sorryAx"; exit 1; fi
bad=$(grep "depends on axioms" <<<"$out" | sed 's/.*depends on axioms: \[//; s/\]//' | tr ',' '\n' \
  | sed 's/ //g' | grep -vE '^(propext|Classical.choice|Quot.sound)$' || true)
if [ -n "$bad" ]; then echo "FAIL: unexpected axioms: $bad"; exit 1; fi
echo "OK: build passed; $n/$expected declarations audited; axioms within {propext, Classical.choice, Quot.sound}"
