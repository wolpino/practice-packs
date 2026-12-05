#!/usr/bin/env bash
# Maintainer check for a debug pack. Run it on a clean copy (before anyone starts fixing).
#   1. The broken code must NOT match expected.txt. Its output is saved as actual.txt.
#   2. The broken code with solutions/<name>/* copied over it MUST match expected.txt.
# Works in a temp copy, so the exercise files are never changed (except actual.txt).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; cd "$DIR"
export PYTHONDONTWRITEBYTECODE=1
bad=0
for ex in exercises/*/; do
  ex="${ex%/}"; name="$(basename "$ex")"
  cmd="$(cat "$ex/cmd" 2>/dev/null || echo "python3 main.py")"
  tmp="$(mktemp -d)"
  cp -R "$ex/." "$tmp/"
  (cd "$tmp" && eval "$cmd") > "$ex/actual.txt" 2>&1 || true
  if diff -q "$ex/expected.txt" "$ex/actual.txt" >/dev/null; then
    echo "FAIL $name: the broken version already matches expected.txt"; bad=1
  fi
  if [[ ! -d "solutions/$name" ]]; then
    echo "FAIL $name: no solutions/$name folder"; bad=1; rm -rf "$tmp"; continue
  fi
  cp -R "solutions/$name/." "$tmp/"
  if (cd "$tmp" && eval "$cmd") 2>&1 | diff -u "$ex/expected.txt" - >/dev/null; then
    echo "ok   $name"
  else
    echo "FAIL $name: the fixed version doesn't match expected.txt"
    (cd "$tmp" && eval "$cmd") 2>&1 | diff -u "$ex/expected.txt" - | head -20
    bad=1
  fi
  rm -rf "$tmp"
done
exit $bad
