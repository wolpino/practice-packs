# 01 · Ticket counts  ·  warm-up  ·  ~15 min

## The prompt (what the interviewer would say)

> Support tickets come in from email and Slack. Write `countByStatus(tickets)`.
> Return how many tickets are in each status. **Every status shows up, even when its count is 0.**

```ts
type Status = "open" | "in_progress" | "waiting_on_member" | "resolved";

interface Ticket {
  id: string;
  status: Status;
  source: "email" | "slack";
}

countByStatus(tickets: Ticket[]): Record<Status, number>
```

### Example

```ts
countByStatus([
  { id: "t1", status: "open", source: "email" },
  { id: "t2", status: "resolved", source: "slack" },
  { id: "t3", status: "open", source: "slack" },
])
// → { open: 2, in_progress: 0, waiting_on_member: 0, resolved: 1 }
```

## Stretch (if you finish early, the interviewer might ask)

- "Now count by source too." What changes, and what stays the same?
- "What happens if a ticket has a status you've never seen?"

---

Write it in `solution.ts`. Test with `./run.sh 1 --test`. Stuck → `./run.sh 1 --hint`.
