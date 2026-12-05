export function createCachedFetcher<T>(
  fetchFn: (key: string) => Promise<T>,
  ttlMs: number,
  now: () => number,
): { get: (key: string) => Promise<T>; calls: () => number } {
  const cache = new Map<string, { value: T; at: number }>();
  const inFlight = new Map<string, Promise<T>>();
  let callCount = 0;

  async function get(key: string): Promise<T> {
    const hit = cache.get(key);
    if (hit && now() - hit.at < ttlMs) return hit.value;

    const pending = inFlight.get(key);
    if (pending) return pending;

    callCount++;
    const startedAt = now();
    const p = fetchFn(key)
      .then((value) => {
        cache.set(key, { value, at: startedAt });
        return value;
      })
      .finally(() => inFlight.delete(key));
    inFlight.set(key, p);
    return p;
  }

  return { get, calls: () => callCount };
}
