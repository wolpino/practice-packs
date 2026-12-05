# Hints · 03

1. Keep two things inside the closure: `const cache = new Map<string, { value: T; at: number }>()` and a call counter.
2. In `get`: if the cache has a fresh entry (`now() - entry.at < ttlMs`), return it.
3. For rule 4, also keep `const inFlight = new Map<string, Promise<T>>()`. If a key is already in flight, return that same promise.
4. When the promise settles: on success, save to `cache`. Either way, delete it from `inFlight`. (`.finally()` helps.)
