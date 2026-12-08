import { check, done, load } from "../../lib/check.ts";
const { countByStatus } = await load(import.meta.dirname);

console.log("01 · Ticket counts");
await check("example from the prompt", () => countByStatus([
  { id: "t1", status: "open", source: "email" },
  { id: "t2", status: "resolved", source: "slack" },
  { id: "t3", status: "open", source: "slack" },
]), { open: 2, in_progress: 0, waiting_on_member: 0, resolved: 1 });
await check("empty list → all zeros", () => countByStatus([]),
  { open: 0, in_progress: 0, waiting_on_member: 0, resolved: 0 });
await check("one of each", () => countByStatus([
  { id: "a", status: "open", source: "email" },
  { id: "b", status: "in_progress", source: "email" },
  { id: "c", status: "waiting_on_member", source: "slack" },
  { id: "d", status: "resolved", source: "slack" },
]), { open: 1, in_progress: 1, waiting_on_member: 1, resolved: 1 });
done();
