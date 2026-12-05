# {{TITLE}} · debug drills

{{ONE_LINE_CONTEXT}}

Each exercise is a small program that prints the wrong thing. You get the command, the output it **should** print, and the output it **does** print. Find the bugs and fix them. There are no hints in the code.

```
THE ROUND                          THIS PACK
─────────────────────────────      ─────────────────────────────────────
"here's a repo, it's broken" ───►  ./run.sh N          (briefing only)
you compare and guess        ───►  CALM.md             (the debug loop)
you dig in and fix           ───►  exercises/NN-*/     (the code)
you prove it works           ───►  ./run.sh N --check
```

## How to practice

1. `./run.sh 1`: read the command, expected output, actual output and diff. **Don't open the code yet.**
2. Say a guess out loud about what's wrong.
3. Open the code. Start at the entry point (`main.py`) and follow the data.
4. Fix, then `./run.sh 1 --check`. Keep going until it matches.
5. Stuck? `./run.sh 1 --hint`. Done or really stuck? `./run.sh 1 --answer`.
6. Redo one later with `./run.sh 1 --reset` (needs git).

Each exercise README has a short **START HERE** brief, then a long background section. The background is noise on purpose, like a real codebase's docs. Practice skipping it.

## Exercises

| # | Name | Bugs | ~min | Theme |
|---|------|------|------|-------|
{{EXERCISE_TABLE}}

## Bug types in this pack

{{BUG_CLASS_LIST}}

## Requirements

{{REQUIREMENTS}}

---

Maintainers: `./verify.sh` checks that every exercise is broken and every fix works.
