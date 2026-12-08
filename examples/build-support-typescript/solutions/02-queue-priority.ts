export type Severity = "high" | "medium" | "low";
export interface Issue { id: string; severity: Severity; affectedCount: number; blocksCustomer: boolean; createdAt: string; }

const RANK: Record<Severity, number> = { high: 0, medium: 1, low: 2 };

export function prioritize(issues: Issue[]): Issue[] {
  return [...issues].sort((a, b) => {
    if (a.blocksCustomer !== b.blocksCustomer) return a.blocksCustomer ? -1 : 1;
    if (a.severity !== b.severity) return RANK[a.severity] - RANK[b.severity];
    if (a.affectedCount !== b.affectedCount) return b.affectedCount - a.affectedCount;
    return Date.parse(a.createdAt) - Date.parse(b.createdAt);
  });
}
