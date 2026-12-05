// Tiny test runner. Prints ✓ / ✗ per case, then a total.
import { isDeepStrictEqual, inspect } from "node:util";

let passed = 0;
let failed = 0;

export async function check(name: string, run: () => unknown | Promise<unknown>, expected: unknown) {
  try {
    const actual = await run();
    if (isDeepStrictEqual(actual, expected)) {
      passed++;
      console.log(`  ✓ ${name}`);
    } else {
      failed++;
      console.log(`  ✗ ${name}`);
      console.log(`      expected: ${inspect(expected, { depth: 6, breakLength: 100 })}`);
      console.log(`      actual:   ${inspect(actual, { depth: 6, breakLength: 100 })}`);
    }
  } catch (e) {
    failed++;
    console.log(`  ✗ ${name}`);
    console.log(`      threw: ${e instanceof Error ? e.message : String(e)}`);
  }
}

export function done() {
  console.log("");
  console.log(failed === 0 ? `All ${passed} passed.` : `${passed} passed, ${failed} failed.`);
  if (failed) process.exitCode = 1;
}

// Tests load your file (exercises/NN/solution.ts) unless IMPL points somewhere else.
export async function load(dir: string) {
  const path = process.env.IMPL ?? `${dir}/solution.ts`;
  return import(path);
}
