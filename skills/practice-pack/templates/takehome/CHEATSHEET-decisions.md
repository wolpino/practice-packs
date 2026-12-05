# The last 15 minutes: the README

Reviewers care about how you decide, not a perfect product. Make the *why* easy to see.

## README skeleton (copy it in)

```markdown
## What this is
One sentence + the click path a reviewer should follow.

## Architecture
UI → API → store
          └→ LLM (server side only)

## Decisions
| Decision | Chose | Didn't choose | Why (short timeline) |
|----------|-------|---------------|----------------------|
| Store | … | … | … |
| Hosting | … | … | … |
| LLM write path | confirm, then save | save automatically | a person checks before anything is written |
| Auth | none | full login | not needed to show the workflow |

## Limits (what's not production-ready yet)
- …

## With more time (in order)
1. …
2. …
3. …

## Run it locally / env vars / public URLs
…
```

## Decisions most take-homes hit

| Decision | Usual pick on a short timeline | Say this |
|----------|-------------------------------|----------|
| Store | in-memory or SQLite | "Swap for Postgres behind the same interface." |
| LLM writes | propose, then a person confirms | "The model suggests; nothing is saved without a click." |
| Validation | schema on the API (Pydantic / zod) | "Bad input is rejected at the edge." |
| Free-tier hosting | sleeps when idle, temporary disk | "The first request may be slow; data resets on redeploy." |
| Tests | a few on the core logic | "I tested the part that would hurt most if it broke." |
