#!/usr/bin/env bash
# Build drills: a prompt, an empty starter, and tests. Write it, then make the tests pass.
# Usage: ./run.sh <n> [--test|--time|--hint|--answer|--reset]
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"
export PYTHONDONTWRITEBYTECODE=1

usage() {
  cat <<U
./run.sh <n>            show the prompt (start here; don't open the code yet)
./run.sh <n> --time     show the prompt + start a timer (half-time and time's-up nudges)
./run.sh <n> --test     run the tests against your solution file
./run.sh <n> --hint     show the hints (small nudge first, bigger ones after)
./run.sh <n> --answer   show one reference answer (after you've tried)
./run.sh <n> --reset    put the empty starter back so you can redo it

Exercises:
U
  for d in exercises/*/; do echo "  $(basename "$d" | sed 's/-/ · /')"; done
}

[[ $# -lt 1 ]] && { usage; exit 1; }
N="$(printf '%02d' "$((10#$1))")"; shift || true
EX="$(ls -d exercises/${N}-* 2>/dev/null | head -1 || true)"
[[ -z "$EX" ]] && { echo "No exercise $N."; usage; exit 1; }
NAME="$(basename "$EX")"
MODE="${1:---prompt}"

# Each exercise is TypeScript (test.ts) or Python (test.py).
if [[ -f "$EX/test.py" ]]; then EXT=py; else EXT=ts; fi

run_tsx() { if command -v tsx >/dev/null; then tsx "$@"; else npx --yes tsx "$@"; fi; }
run_test() { if [[ "$EXT" == py ]]; then python3 "$EX/test.py"; else run_tsx "$EX/test.ts"; fi; }
minutes() { grep -m1 -oE '~[0-9]+ min' "$EX/README.md" | tr -dc '0-9' || true; }

case "$MODE" in
  --prompt|--time)
    echo ""; sed -n '1,/^---$/p' "$EX/README.md" | sed '$d'
    echo ""; echo "Your file: $EX/solution.$EXT"
    echo "Say it out loud: restate → example → plan → code → test → edge cases."
    if [[ "$MODE" == "--time" ]]; then
      M="$(minutes)"; M="${M:-20}"; HALF=$(( M * 30 ))
      echo ""; echo "Timer: $M min. (Ctrl+C to stop.)"
      ( sleep "$HALF"; echo ""; echo ">> Half-time. Say where you are in one sentence. Is there a simpler version that works first?";
        sleep "$HALF"; echo ""; echo ">> Time. Wrap up: say what works, what you'd do next, and one edge case." ) &
      wait
    fi ;;
  --test)   run_test ;;
  --hint)   cat "$EX/hints.md" ;;
  --answer) echo "# One way to do it (yours can differ and still be right)"; echo ""; cat "solutions/$NAME.$EXT" ;;
  --reset)  cp "starters/$NAME.$EXT" "$EX/solution.$EXT"; echo "Reset $EX/solution.$EXT to the empty starter." ;;
  *) usage; exit 1 ;;
esac
