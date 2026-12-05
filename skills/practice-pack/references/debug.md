# Debug mode

Drills a "here's a repo, it prints the wrong thing, fix it" round. The learner sees expected vs actual output **before** reading code, so they practice forming a guess first.

## Layout

```
<pack>/
  README.md  CALM.md  run.sh  verify.sh
  exercises/
    01-short-name/
      README.md       START HERE brief, then --- then background noise
      main.py         entry point: loads data, calls the logic, prints
      data.py         the sample records
      processor.py    the logic, with the bugs
      expected.txt    the correct output, exactly
      hints.md        optional, 2–4 hints from small to big
      cmd             optional, only if not "python3 main.py" (TypeScript: "npx --yes tsx main.ts")
      actual.txt      written by verify.sh. Don't write it by hand; do ship it
  solutions/
    01-short-name/
      processor.py    the fixed file(s). Only files that change.
```

## Quality bar

- **The output tells a story.** A report, a list, a summary: something with lines a person can compare. 5–20 lines of output.
- **Each bug changes the output in a visible way.** Before writing a bug, check that it changes at least one line of the output. A bug that doesn't show up isn't a drill.
- **Bugs look like real mistakes,** not sabotage. No `x = x * 0`. Pick from the list below.
- **Difficulty:** warm-up = 1–2 bugs that show up plainly in one file. Standard = 2 bugs in one file. Hard = 3 bugs across 2 files, often a class with state. Count your bugs before you finish: the table below makes it easy to stack too many.
- **No hints in the code.** No `# BUG` comments, no suspicious names.
- **Small data.** 4–8 records, made up, with exactly the edge cases the bugs need (a capitalized status, a date on the boundary).
- **Deterministic.** If the logic uses dates, use a fixed reference date (`REFERENCE_DATE = date(2026, 3, 1)`), never `today()`. No randomness, no network.
- **The README background is noise on purpose:** 3–5 paragraphs about the made-up system, team channels, nightly jobs. It trains skipping docs that don't matter. Keep the START HERE section above the `---` short.

## Bug types (mix them across a pack)

| Bug type | Python example | Shows up as |
|----------|----------------|-------------|
| Boundary | `>` where the spec says "or more" | one record missing at the edge |
| Wrong key | `.get("speciality")` vs `"specialty"` | `None` in a group |
| Unclean input | `"Active "` / `"ACTIVE"` not normalized | a count is short |
| Wrong sort key | sorted by name instead of date | right rows, wrong order |
| Strings sorted as text | `"2026-3-10" < "2026-3-9"` | dates out of order |
| Mutable default | `def __init__(self, items=[])` | the second object has the first's data. Only shows if the code builds 2+ objects without passing the argument, so design for that |
| Overwrite vs add | `totals[k] = amt` instead of `+=` | totals too small |
| Leftover debug print | `print(counts)` inside the logic | extra lines at the top |
| Early return | `return` inside the loop | only the first group shows |
| Integer / rounding | `//` or `round()` too early | totals off by a little |
| Mutating input | `.sort()` on the caller's list | a later section is reordered |
| Off-by-one dates | `(end - start).days` vs inclusive | "29 days" instead of 30 |

TypeScript equivalents: `==` vs `===`, `.sort()` with no comparator on numbers, a missing `await`, `||` treating `0` as missing (should be `??`), shared object references.

## README brief (above the `---`)

```markdown
# 03 · License expiry  ·  standard  ·  ~15 min

## START HERE

The compliance team runs this every morning to see which licenses expire in
the next 30 days. **Today it's missing some and listing others it shouldn't.**

Run `./run.sh 3` to see expected vs actual output.

---

## Background
(3–5 paragraphs of realistic noise)
```

The `~N min` in the title drives the `--time` timer.

## Hints (hints.md)

```markdown
# Hints · 03 (open one at a time)

1. Compare the two lists. Which licenses are extra? What do they have in common?
2. Look at how "days until expiry" is compared to the window.
3. The order is also wrong. What is the list sorted by?
```

Hint 1 points at the evidence; the last one points at the line.

## Pack README placeholders

| Placeholder | Fill with |
|-------------|-----------|
| `{{TITLE}}` | the theme, e.g. "Logistics" |
| `{{ONE_LINE_CONTEXT}}` | one sentence on the theme; add "All data is made up." |
| `{{EXERCISE_TABLE}}` | one row per exercise: `\| 1 \| Late shipments \| 2 \| 15 \| what the program does \|` (Bugs column: a number, plus "across 2 files" for hard ones) |
| `{{BUG_CLASS_LIST}}` | a bullet per bug type used in the pack, in plain words, without saying which exercise has which |
| `{{REQUIREMENTS}}` | e.g. "Python 3.9+. Nothing to install." |

## Worked example

`examples/debug-healthcare-python/` at the root of the practice-packs repo (two folders up from this skill: `../../examples/`). If it isn't there, the layout and rules above are enough.
