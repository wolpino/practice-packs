import { check, done, load } from "../../lib/check.ts";
const { prioritize } = await load(import.meta.dirname);

const mk = (id: string, severity: string, affectedCount: number, blocksCustomer: boolean, createdAt = "2026-11-01T00:00:00Z") =>
  ({ id, severity, affectedCount, blocksCustomer, createdAt });
const ids = (xs: { id: string }[]) => xs.map((x) => x.id);

console.log("02 · Queue priority");
await check("example: blocksCustomer beats severity and volume", () => ids(prioritize([
  mk("low50", "low", 50, false), mk("high1", "high", 1, false), mk("med3blocked", "medium", 3, true),
])), ["med3blocked", "high1", "low50"]);
await check("same severity → more people first", () => ids(prioritize([
  mk("a", "medium", 2, false), mk("b", "medium", 9, false),
])), ["b", "a"]);
await check("full tie → oldest first", () => ids(prioritize([
  mk("new", "high", 4, false, "2026-11-03T00:00:00Z"), mk("old", "high", 4, false, "2026-11-01T00:00:00Z"),
])), ["old", "new"]);
await check("two customer-blockers sort by severity between them", () => ids(prioritize([
  mk("b-low", "low", 1, true), mk("b-high", "high", 1, true), mk("x", "high", 100, false),
])), ["b-high", "b-low", "x"]);
await check("input array is not changed", () => {
  const input = [mk("b", "low", 1, false), mk("a", "high", 1, false)];
  prioritize(input);
  return ids(input);
}, ["b", "a"]);
await check("empty", () => prioritize([]), []);
done();
