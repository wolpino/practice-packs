# Build mode

Drills a live "here's a prompt, write it and talk me through it" round. Each exercise is small on purpose. The point is to make the loop in CALM.md automatic.

## Layout

```
<pack>/
  README.md  CALM.md  run.sh  verify.sh  package.json
  lib/check.ts   lib/check.py      tiny test runners (keep the ones you use)
  exercises/
    01-short-name/
      README.md      the prompt, then --- then the run commands
      hints.md       3–4 hints, small to big
      test.ts        or test.py
      solution.ts    or solution.py: identical to the starter
  starters/01-short-name.ts        empty function with types and a TODO
  solutions/01-short-name.ts       one clear reference answer
```

## Picking the exercises

**Difficulty:** warm-up = one loop or one rule, ~15 min. Standard = several rules or one data structure trick, ~20 min. Hard = async, closures, or state across calls, ~25 min.

Order them from warm-up to hard. A good 6-exercise spread:

| Slot | Skill | Example prompt shape |
|------|-------|----------------------|
| 1 | loops, objects/dicts | count records by status; every status appears, even at 0 |
| 2 | if/return order, dates | classify one record by a short list of rules |
| 3 | sort comparator, multiple keys | order a queue by 3–4 rules with ties |
| 4 | Map/Set, grouping, string cleanup | group near-duplicates by a normalized key |
| 5 | async, try/catch, retry | call a flaky function up to N times |
| 6 | closures, caching, promises | cache a slow lookup with a TTL, one call for parallel requests |

Others that work: rate limiter, merge two sorted lists of events, parse a log line, a small state machine, paginate an API, diff two lists of records.

## The prompt (README.md)

```markdown
# 03 · Queue priority  ·  standard  ·  ~20 min

## The prompt

> One or two sentences, the way an interviewer says it.

(the function signature with types)

### Rules
1. …numbered, testable…

### Example
(one input → output)

## Stretch

- "A follow-up question the interviewer might ask."
- "Another one that's about design, not code."

---

`./run.sh 3 --test` · `./run.sh 3 --hint`
```

## Tests

- 4–6 checks per exercise. **The first is always the example from the prompt.**
- Then one check per rule, then edge cases: empty input, ties, input not mutated.
- Test names are plain sentences: `"same severity → more people first"`.
- For time-dependent code, take `now: () => number` as a parameter so tests control the clock.

TypeScript test file:

```ts
import { check, done, load } from "../../lib/check.ts";
const { prioritize } = await load(import.meta.dirname);

console.log("03 · Queue priority");
await check("example from the prompt", () => prioritize([...]), [...]);
done();
```

Python test file:

```python
import sys, pathlib; sys.path.insert(0, str(pathlib.Path(__file__).parents[2] / "lib"))
from check import check, done, load
sol = load(__file__)

print("04 · Group repeats")
check("example from the prompt", lambda: sol.group_repeats([...]), {...})
done()
```

## Starters

Types and the signature only, then:

```ts
// TODO
throw new Error("not done yet");
```
```python
# TODO
raise NotImplementedError("not done yet")
```

This makes every test fail cleanly, which `verify.sh` checks.

## Reference answers

The plainest correct version, not the cleverest. A learner should be able to read it in a minute. Comments only where the trick is (for example, why the in-flight map exists).

## Pack README placeholders

| Placeholder | Fill with |
|-------------|-----------|
| `{{TITLE}}` | the theme |
| `{{ONE_LINE_CONTEXT}}` | one sentence on the theme and the languages used |
| `{{EXERCISE_TABLE}}` | one row per exercise: `\| 1 \| Ticket counts \| types, loops, objects \| TS \| 15 \|` |
| `{{REQUIREMENTS}}` | Node 20+ for TypeScript, Python 3.9+ for Python, whichever apply |

## Worked example

`examples/build-support-typescript/` at the root of the practice-packs repo (`../../examples/` from this skill). If it isn't there, the layout and rules above are enough.
