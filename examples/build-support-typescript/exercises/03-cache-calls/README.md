# 03 · Cut the API calls  ·  closures + async  ·  ~25 min


## The prompt

> We call a slow vendor API to look up a customer's plan. The same customers get looked up over and over. Wrap the fetch so repeat lookups are served from a cache for a while.

```ts
createCachedFetcher<T>(
  fetchFn: (key: string) => Promise<T>,
  ttlMs: number,
  now: () => number,              // passed in so tests control the clock
): {
  get: (key: string) => Promise<T>;
  calls: () => number;            // how many times fetchFn actually ran
}
```

### Rules

1. First `get("m1")` → calls `fetchFn("m1")`, remembers the value and the time.
2. Another `get("m1")` within `ttlMs` → returns the saved value. **No new call.**
3. After `ttlMs` has passed → fetch again.
4. **Two `get("m1")` at the same moment, before the first finishes → only ONE call.** Both get the same answer.
5. If `fetchFn` rejects, don't cache it. The next `get` tries again.

## Stretch

- "Where would this cache live if we had 4 servers?" (In memory = per server. Redis = shared.)
- "Which data is safe to cache, and which isn't?" (A plan name: fine. Anything with personal data: think hard about where it sits and for how long.)

---

`./run.sh 3 --test` · `./run.sh 3 --hint`
