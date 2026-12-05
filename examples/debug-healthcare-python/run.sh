#!/usr/bin/env bash
# Debug drills: broken code + expected output. Find and fix the bugs.
# Usage: ./run.sh <n> [--run|--check|--time|--hint|--answer|--reset]
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"
export PYTHONDONTWRITEBYTECODE=1

usage() {
  cat <<U
./run.sh <n>            the briefing: command, expected vs actual output (start here, don't open the code yet)
./run.sh <n> --time     the briefing + a timer (half-time and time's-up nudges)
./run.sh <n> --run      run the program and print what it prints now
./run.sh <n> --check    run it and compare with expected.txt (use after a fix)
./run.sh <n> --hint     show the hints (small nudge first, bigger ones after)
./run.sh <n> --answer   show what the fix looks like (after you've tried)
./run.sh <n> --reset    put the broken code back so you can redo it (needs git)

Exercises:
U
  for d in exercises/*/; do echo "  $(basename "$d" | sed 's/-/ · /')"; done
}

[[ $# -lt 1 ]] && { usage; exit 1; }
N="$(printf '%02d' "$((10#$1))")"; shift || true
EX="$(ls -d exercises/${N}-* 2>/dev/null | head -1 || true)"
[[ -z "$EX" ]] && { echo "No exercise $N."; usage; exit 1; }
NAME="$(basename "$EX")"
MODE="${1:---briefing}"
CMD="$(cat "$EX/cmd" 2>/dev/null || echo "python3 main.py")"

minutes() { grep -m1 -oE '~[0-9]+ min' "$EX/README.md" | tr -dc '0-9' || true; }
run_it() { (cd "$EX" && eval "$CMD") 2>&1 || true; }

briefing() {
  echo "=== $NAME ==="
  echo ""
  sed -n '1,/^---$/p' "$EX/README.md" | sed '$d'
  echo "Command:  (cd $EX && $CMD)"
  echo ""
  echo "--- Expected output ---"
  cat "$EX/expected.txt"
  echo ""
  echo "--- Actual output (what it prints today) ---"
  if [[ -f "$EX/actual.txt" ]]; then cat "$EX/actual.txt"; else run_it; fi
  echo ""
  echo "--- Diff (- expected, + actual) ---"
  if [[ -f "$EX/actual.txt" ]]; then diff -u "$EX/expected.txt" "$EX/actual.txt" | tail -n +3 || true; fi
  echo ""
  echo "Say a guess out loud before you open any code. Then find the entry point and follow the data."
}

case "$MODE" in
  --briefing) briefing ;;
  --time)
    briefing
    M="$(minutes)"; M="${M:-15}"; HALF=$(( M * 30 ))
    echo ""; echo "Timer: $M min. (Ctrl+C to stop.)"
    ( sleep "$HALF"; echo ""; echo ">> Half-time. Say your current guess in one sentence. Have you confirmed it with a print?";
      sleep "$HALF"; echo ""; echo ">> Time. Say what you fixed, what's still wrong, and where you'd look next." ) &
    wait ;;
  --run) run_it ;;
  --check)
    OUT="$(run_it)"
    if diff -u "$EX/expected.txt" <(printf '%s\n' "$OUT"); then
      echo ""; echo "✓ Output matches expected.txt"
    else
      echo ""; echo "✗ Still different from expected.txt (lines with - are expected, + are yours)"; exit 1
    fi ;;
  --hint) [[ -f "$EX/hints.md" ]] && cat "$EX/hints.md" || echo "No hints for this one." ;;
  --answer)
    echo "# The fix (other fixes can be right too, as long as --check passes)"
    for f in solutions/"$NAME"/*; do
      B="$(basename "$f")"
      echo ""; echo "## $B  (- broken, + fixed)"
      # Compare against the original broken file if git has it, so your own edits don't muddy the diff.
      if ORIG="$(git show "HEAD:./$EX/$B" 2>/dev/null)"; then
        diff -u <(printf '%s\n' "$ORIG") "$f" | tail -n +3 || true
      else
        diff -u "$EX/$B" "$f" | tail -n +3 || true
      fi
    done ;;
  --reset)
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
      git checkout -- "$EX" && echo "Reset $EX to the broken version."
    else
      echo "Reset needs git. Re-copy the pack to start over."
    fi ;;
  *) usage; exit 1 ;;
esac
