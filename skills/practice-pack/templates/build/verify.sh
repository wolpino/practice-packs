#!/usr/bin/env bash
# Maintainer check for a build pack:
#   - every starter FAILS its tests (so the tests actually test something)
#   - every reference answer PASSES
#   - every exercises/<n>/solution file is the same as its starter (so learners start empty)
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; cd "$DIR"
export PYTHONDONTWRITEBYTECODE=1
run_tsx() { if command -v tsx >/dev/null; then tsx "$@"; else npx --yes tsx "$@"; fi; }
bad=0
for ex in exercises/*/; do
  ex="${ex%/}"; n="$(basename "$ex")"
  if [[ -f "$ex/test.py" ]]; then EXT=py; T=(python3 "$ex/test.py"); else EXT=ts; T=(run_tsx "$ex/test.ts"); fi
  out="$(mktemp)"
  if IMPL="$DIR/starters/$n.$EXT" "${T[@]}" >/dev/null 2>&1; then echo "FAIL $n: the empty starter passes"; bad=1; fi
  if IMPL="$DIR/solutions/$n.$EXT" "${T[@]}" >"$out" 2>&1; then echo "ok   $n"; else echo "FAIL $n: the reference answer fails"; cat "$out"; bad=1; fi
  if ! diff -q "starters/$n.$EXT" "$ex/solution.$EXT" >/dev/null 2>&1; then
    echo "note $n: solution.$EXT differs from the starter (fine if someone is mid-practice)"
  fi
  rm -f "$out"
done
exit $bad
