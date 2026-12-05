export function createCachedFetcher<T>(
  fetchFn: (key: string) => Promise<T>,
  ttlMs: number,
  now: () => number,
): { get: (key: string) => Promise<T>; calls: () => number } {
  // TODO
  throw new Error("not done yet");
}
