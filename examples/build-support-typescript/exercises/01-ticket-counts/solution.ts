export type Status = "open" | "in_progress" | "waiting_on_member" | "resolved";

export interface Ticket {
  id: string;
  status: Status;
  source: "email" | "slack";
}

export function countByStatus(tickets: Ticket[]): Record<Status, number> {
  // TODO
  throw new Error("not done yet");
}
