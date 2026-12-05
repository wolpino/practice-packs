# {{TITLE}} · build drills

{{ONE_LINE_CONTEXT}}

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
{{EXERCISE_TABLE}}

## Requirements

{{REQUIREMENTS}}

---

Maintainers: `./verify.sh` checks that every empty starter fails and every reference answer passes.
