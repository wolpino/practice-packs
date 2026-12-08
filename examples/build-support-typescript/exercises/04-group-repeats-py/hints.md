# Hints · 04

1. Digits: `re.sub(r"\d+", "#", message.lower()).strip()`.
2. Keep a dict keyed by signature. Each value holds a count and a `set()` of customer ids.
3. At the end, build the list of dicts: `"customers": len(entry["customers"])`.
4. Sort with a tuple key: `key=lambda g: (-g["count"], g["signature"])`. The minus sign makes the count go biggest first.
