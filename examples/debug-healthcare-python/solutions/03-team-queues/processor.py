from team_queue import TeamQueue


def build_queues(tasks):
    queues = {}
    for task in tasks:
        team = task["team"]
        if team not in queues:
            queues[team] = TeamQueue(team)
        queues[team].add(task)
    return queues


def urgent(tasks, min_priority):
    return [t for t in tasks if t["priority"] >= min_priority]


def oldest_first(tasks):
    # "2026-3-10" sorts before "2026-3-9" as text, so compare numbers.
    return sorted(tasks, key=lambda t: tuple(int(part) for part in t["created"].split("-")))


def build_report(tasks, min_priority):
    lines = []
    for team, queue in sorted(build_queues(tasks).items()):
        shown = oldest_first(urgent(queue.tasks, min_priority))
        lines.append(f"{team} queue (priority {min_priority}+)")
        for t in shown:
            who = t["assignee"] or "unassigned"
            lines.append(f"  {t['created']:<10} {t['id']}  p{t['priority']}  {who}")
        lines.append(f"  Unassigned: {sum(1 for t in shown if t['assignee'] is None)}")
        lines.append("")
    return "\n".join(lines).rstrip()
