# 02 · Queue priority  ·  standard  ·  ~20 min

## The prompt

> Sort the support queue so the on-call engineer works the right thing first.

```ts
type Severity = "high" | "medium" | "low";

interface Issue {
  id: string;
  severity: Severity;
  affectedCount: number;     // how many people hit it
  blocksCustomer: boolean;       // a customer is blocked from doing their job
  createdAt: string;         // ISO date-time
}

prioritize(issues: Issue[]): Issue[]   // returns a NEW sorted array; don't change the input
```

### Order

1. `blocksCustomer: true` first, always. **It beats severity and volume.**
2. Then severity: high → medium → low.
3. Then `affectedCount`, biggest first.
4. Ties after that: oldest `createdAt` first.

### Example

```
in:  [ low·50 people, high·1, medium·3·blocks ]
out: [ medium·3·blocks, high·1, low·50 ]
```

## Stretch

- "Why return a new array instead of sorting in place?"
- "Product wants a `score` instead of a strict order. How would you build that, and what do you lose?"

---

`./run.sh 2 --test` · `./run.sh 2 --hint`
