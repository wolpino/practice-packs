# Support tooling · build drills

An example pack themed on an internal support team: tickets, a triage queue and noisy error logs. Three exercises in TypeScript, one in Python.

Each exercise is a short prompt, the way an interviewer would say it. You write the function, then run the tests. They start easy and get harder.

```
THE ROUND                          THIS PACK
─────────────────────────────      ─────────────────────────────────────
prompt arrives          ──────►    ./run.sh N        (prompt only)
you think out loud      ──────►    CALM.md           (the 6-step loop)
you write code          ──────►    exercises/NN-*/solution.{ts,py}
you check it works      ──────►    ./run.sh N --test
they ask "what if…"     ──────►    "Stretch" questions in each prompt
```

## How to practice

1. `./run.sh 1` shows the prompt. Add `--time` for a timer.
2. Follow the loop in [CALM.md](CALM.md) out loud: restate, example, plan, code, test, edges.
3. Write your answer in the solution file it names. `./run.sh 1 --test` to check.
4. Stuck? `./run.sh 1 --hint`. After you've tried: `./run.sh 1 --answer`.
5. Redo one later: `./run.sh 1 --reset`.

## Exercises

| # | Name | Skill it drills | Lang | ~min |
|---|------|-----------------|------|------|
| 1 | Ticket counts | types, loops, objects | TS | 15 |
| 2 | Queue priority | sort comparator with several rules | TS | 20 |
| 3 | Cut the API calls | closures, caching, promises | TS | 25 |
| 4 | Group repeat errors | dicts, sets, regex | Python | 20 |

## Requirements

Node 20+ (the TypeScript tests run with `tsx`, fetched by `npx` if you don't have it). Python 3.9+ for exercise 4.

---

Maintainers: `./verify.sh` checks that every empty starter fails and every reference answer passes.
