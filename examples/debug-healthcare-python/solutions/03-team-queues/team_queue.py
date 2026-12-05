class TeamQueue:
    def __init__(self, team, tasks=None):
        self.team = team
        self.tasks = tasks if tasks is not None else []

    def add(self, task):
        self.tasks.append(task)

    def unassigned(self):
        return [t for t in self.tasks if t["assignee"] is None]
