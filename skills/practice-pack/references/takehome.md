# Take-home mode

Rehearses a timed "build and deploy a small app" assessment. The learner builds it themselves, with AI tools if the real one allows them. **The pack doesn't build the app.** It writes the brief, the plan and the coach so the practice runs feel like the real thing.

## Layout (all from templates/takehome)

```
<pack>/
  README.md                 overview, stack, schedule
  BRIEF.md                  run A: a made-up assessment brief
  BRIEF-B.md                run B: same shape, different domain words
  PLAN.md                   milestones, setup, deploy steps, cut list
  COACH.md                  goes into the practice repo as AGENTS.md / CLAUDE.md
  CHEATSHEET-packet.md      first 15 minutes
  CHEATSHEET-decisions.md   last 15 minutes (README)
  CHECKLIST.md              the real day
```

`BRIEF-B.md` is a second copy of `BRIEF.md`'s template, filled in differently.

## Pick the core flow first

Everything hangs on one short flow. Pick it from the theme and the job description:

| If the role is about… | Core flow |
|-----------------------|-----------|
| AI / automation / "workflow" | messy text → LLM proposes structure → person confirms → save → list |
| Data / integrations | upload or fetch records → validate → store → summary view |
| Internal tools | list → filter → edit with validation → audit log |
| Product / full stack | create → list → detail → one interesting action (search, status change) |

Put it in a code block in README, COACH and CHEATSHEET-packet the same way, word for word.

## The briefs

- Read like a real take-home: background, problem, what to build, what they're looking for, sample input.
- **4–6 requirements.** At least one must be "deploy it publicly".
- Sample input should be realistic and messy (for LLM flows: a pasted email or note with typos and missing fields).
- Run B: same core flow and stack, different nouns. A healthcare intake brief becomes a referral or benefits-check brief, a logistics one becomes returns. Practicing the same shape with new words is how it becomes automatic.
- Company theme: the background reads like that company's world, from the learner's notes. Never recreate the real assessment.

## The stack

Default, if the job description doesn't say otherwise:

| Part | Choice | Docs |
|------|--------|------|
| API | Python + FastAPI | https://fastapi.tiangolo.com/ |
| UI | Vite + React + TypeScript | https://vite.dev/guide/ |
| Store | in-memory or SQLite | https://fastapi.tiangolo.com/tutorial/sql-databases/ |
| LLM | whichever the learner has a key for; key on the server only | the provider's quickstart |
| Hosting | one host for both, e.g. Render (web service + static site) | https://render.com/docs/deploy-fastapi |

If the job description names a stack (Node/Express, Next.js, Django, Go), use it. Only use official docs links, and only ones you're confident exist.

## Schedule

With an interview date: count back. Without: three sessions.

| Session | What | Done when |
|---------|------|-----------|
| 1 (1–2h) | Setup + M1–M2 locally, untimed | UI creates and lists items from the local API |
| 2 (2–3h) | M3–M4: core workflow + deploy | the demo path works from a phone |
| 3 (timed, full length) | Run B from scratch with BRIEF-B | submitted, README filled in |

Leave the day before the real one light.

## COACH.md

Fill in the assessment facts (what the learner knows from the recruiter: length, submission format, AI tools allowed, languages), the locked stack, the core flow, the milestones and the docs links. It must work on its own: the AI reading it won't see the pack.

## Worked example

`examples/takehome-intake-notes/` at the root of the practice-packs repo (`../../examples/` from this skill).
