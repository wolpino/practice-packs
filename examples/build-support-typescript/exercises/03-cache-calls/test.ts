import { check, done, load } from "../../lib/check.ts";
const { createCachedFetcher } = await load(import.meta.dirname);

function setup(ttl = 1000) {
  let t = 0;
  let fail = false;
  const fetchFn = async (key: string) => {
    await new Promise((r) => setTimeout(r, 5));
    if (fail) throw new Error("vendor down");
    return `plan-for-${key}@${t}`;
  };
  const c = createCachedFetcher(fetchFn, ttl, () => t);
  return { c, tick: (ms: number) => { t += ms; }, setFail: (v: boolean) => { fail = v; } };
}

console.log("03 · Cut the API calls");
await check("second get within ttl → cached, 1 call", async () => {
  const { c, tick } = setup();
  const a = await c.get("m1"); tick(500);
  const b = await c.get("m1");
  return { a, b, calls: c.calls() };
}, { a: "plan-for-m1@0", b: "plan-for-m1@0", calls: 1 });

await check("after ttl → fetches again", async () => {
  const { c, tick } = setup();
  await c.get("m1"); tick(1500);
  const b = await c.get("m1");
  return { b, calls: c.calls() };
}, { b: "plan-for-m1@1500", calls: 2 });

await check("different keys → separate calls", async () => {
  const { c } = setup();
  await c.get("m1"); await c.get("m2");
  return c.calls();
}, 2);

await check("two gets at the same time → ONE call", async () => {
  const { c } = setup();
  const [a, b] = await Promise.all([c.get("m1"), c.get("m1")]);
  return { same: a === b, calls: c.calls() };
}, { same: true, calls: 1 });

await check("errors aren't cached", async () => {
  const { c, setFail } = setup();
  setFail(true);
  let first = "";
  try { await c.get("m1"); } catch (e) { first = (e as Error).message; }
  setFail(false);
  const second = await c.get("m1");
  return { first, second, calls: c.calls() };
}, { first: "vendor down", second: "plan-for-m1@0", calls: 2 });
done();
