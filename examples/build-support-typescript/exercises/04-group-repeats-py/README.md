# 04 · Group repeat errors (Python)  ·  standard  ·  ~20 min

## The prompt

> Error messages from our logs look different only because of IDs and numbers. Group them so we can see which problem keeps coming back.

```python
# each event: {"message": str, "customer_id": str}

group_repeats(events: list[dict]) -> list[dict]
# each group: {"signature": str, "count": int, "customers": int}
```

### How to clean a message into a signature

1. Lowercase it.
2. Replace every run of digits with `#`.
3. Trim spaces at the ends.

`"Order 4812 failed to sync for customer 77"` → `"order # failed to sync for customer #"`

### Order of the result

Highest `count` first. Ties: signature A→Z.

`customers` is how many **different** customers hit that error.

## Stretch

- "One customer hits the same error 40 times. Should that rank above 5 different customers hitting it once?" (That's why `customers` is there.)
- "What else would you strip besides digits?" (UUIDs, emails.)

---

`./run.sh 4 --test` · `./run.sh 4 --hint`
