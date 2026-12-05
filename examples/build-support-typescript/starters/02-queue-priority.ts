export type Severity = "high" | "medium" | "low";

export interface Issue {
  id: string;
  severity: Severity;
  affectedCount: number;
  blocksCustomer: boolean;
  createdAt: string;
}

export function prioritize(issues: Issue[]): Issue[] {
  // TODO
  throw new Error("not done yet");
}
