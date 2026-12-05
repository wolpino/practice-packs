# Healthcare credentialing · debug drills

An example pack themed on a company that credentials doctors and nurses: tracking licenses, statuses and work queues. All data is made up.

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
| 1 | Provider summary | 2 | 15 | count providers by status and specialty |
| 2 | License expiry | 2 | 15 | licenses expiring in the next 30 days |
| 3 | Team queues | 3, across 2 files | 20 | urgent tasks per team, oldest first |

## Bug types in this pack

- messy input that isn't cleaned (`"Active "`, `"ACTIVE"`)
- reading the wrong dict key
- an off-by-one at the edge of a range
- sorting by the wrong field
- dates stored as text sorting in the wrong order
- a mutable default argument shared between objects

## Requirements

Python 3.9+. Nothing to install.

---

Maintainers: `./verify.sh` checks that every exercise is broken and every fix works.
