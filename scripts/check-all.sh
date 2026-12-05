#!/usr/bin/env bash
# Verify every example pack, and that no unfilled {{PLACEHOLDER}} is left in examples.
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
bad=0
for pack in "$ROOT"/examples/*/; do
  name="$(basename "$pack")"
  if [[ -x "$pack/verify.sh" ]]; then
    echo "== $name"
    "$pack/verify.sh" || bad=1
  fi
done
if grep -rn '{{' "$ROOT/examples"; then
  echo "FAIL: unfilled placeholders above"; bad=1
fi
[[ $bad == 0 ]] && echo "" && echo "All examples pass."
exit $bad
