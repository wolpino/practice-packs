# 03 · Team queues  ·  hard  ·  ~20 min

## START HERE

Each team sees its own queue of urgent tasks (**priority 3 or higher**), oldest first, with a count of unassigned ones. **Every queue shows the wrong tasks, some urgent tasks are missing, and the order is off.** There are three bugs across two files.

Run `./run.sh 3` to see expected vs actual output.

---

## Background

Credentialing work is split into team queues. Intake collects documents and verifies identity. Review checks primary sources and prepares files for committee. Each team lead reviews their queue at standup and assigns anything unowned.

Priority runs 1 (whenever) to 5 (blocking a provider from seeing patients). Anything 3 or above shows on the standup screen. Lower-priority work is pulled in when the urgent queue is empty.

Task dates come from the legacy workflow engine, which writes them without zero-padding. A migration to ISO timestamps is planned but blocked on the reporting team.

The queue screen refreshes every five minutes. Leads have asked for a "stale" badge on anything older than a week; that's tracked separately.
