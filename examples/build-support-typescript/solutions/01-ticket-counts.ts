export type Status = "open" | "in_progress" | "waiting_on_member" | "resolved";
export interface Ticket { id: string; status: Status; source: "email" | "slack"; }

export function countByStatus(tickets: Ticket[]): Record<Status, number> {
  const counts: Record<Status, number> = { open: 0, in_progress: 0, waiting_on_member: 0, resolved: 0 };
  for (const t of tickets) counts[t.status] += 1;
  return counts;
}
