# Intake notes · take-home rehearsal

An example take-home rehearsal themed on healthcare admin work: turning messy notes into structured records with an LLM, with a person checking before anything is saved. All data is made up.

You build and deploy a small working app against a made-up brief, on a timer, the way a real take-home works. Then you do it again with a different brief. The second run is where it starts to feel automatic.

```
REAL TAKE-HOME                     THIS PACK
─────────────────────────────      ─────────────────────────────────────
brief arrives           ──────►    BRIEF.md (run A) · BRIEF-B.md (run B)
first 15 minutes        ──────►    CHEATSHEET-packet.md  (must / should / cut)
build with AI tools     ──────►    COACH.md → paste into the practice repo
deploy                  ──────►    PLAN.md  "Deploy" section
last 15 minutes         ──────►    CHEATSHEET-decisions.md  (README)
submit                  ──────►    CHECKLIST.md
```

## The shape you're practicing

```
messy note → LLM proposes fields → person edits + confirms → save → list
```

Many AI-flavored take-homes boil down to this: unstructured text in, structured records out, with a human check in the middle. Practice it twice with different nouns and you can adapt it to most briefs in the first 15 minutes.

## Stack

| Part | Choice | Docs |
|------|--------|------|
| API | Python + FastAPI | https://fastapi.tiangolo.com/ |
| UI | Vite + React + TypeScript | https://vite.dev/guide/ |
| Store | in-memory dict, or SQLite | https://fastapi.tiangolo.com/tutorial/sql-databases/ |
| LLM | any provider you have a key for; key on the API server only | your provider's quickstart |
| Hosting | Render: web service for the API, static site for the UI | https://render.com/docs/deploy-fastapi |

Pick once and keep it for every run. On the real day, don't try a new host or a new LLM.

## Schedule

| When | What | Done when |
|------|------|-----------|
| Session 1 (1–2h) | Get an LLM key. Setup + M1–M2 locally, no timer | The UI creates and lists items from the local API |
| Session 2 (2–3h) | M3–M4: the extract → confirm flow, then deploy | The demo path works from your phone |
| Session 3 (4h, timed) | Run B from scratch with BRIEF-B.md, new repo | Submitted to yourself, README filled in |
| Day before | Nothing new. Reread the cheatsheets | |

## How to use the coach

1. Make an empty practice repo (one per run, don't reuse).
2. Copy [COACH.md](COACH.md) into it as `AGENTS.md` (and `CLAUDE.md` if you use Claude Code).
3. Give your AI tool the brief. The coach is set to **review and nudge**, not to build it for you, unless you ask it to build a piece.

## Files

| File | Open it when |
|------|--------------|
| [BRIEF.md](BRIEF.md) | Run A starts |
| [BRIEF-B.md](BRIEF-B.md) | Run B starts (same shape, different domain words) |
| [PLAN.md](PLAN.md) | Setting up, and when you deploy |
| [COACH.md](COACH.md) | Setting up a new practice repo |
| [CHEATSHEET-packet.md](CHEATSHEET-packet.md) | The first 15 minutes of any run |
| [CHEATSHEET-decisions.md](CHEATSHEET-decisions.md) | The last 15 minutes: writing the README |
| [CHECKLIST.md](CHECKLIST.md) | The real day |
