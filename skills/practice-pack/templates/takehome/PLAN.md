# Plan · {{TITLE}}

## Milestones

Small ones, in order. Each one leaves you with something that works, so you can stop at any of them and still submit.

| # | Milestone | Done when |
|---|-----------|-----------|
| M1 | API alive | `GET /health` and basic create/list work locally |
| M2 | UI talks to API | The UI lists and creates items against your local API |
| M3 | The core workflow | {{CORE_WORKFLOW_DONE_WHEN}} |
| M4 | Deployed | Both public URLs work from your phone or a private window |
| M5 | README + submit | Decisions table filled in; links sent |

## Setup

```bash
{{SETUP_COMMANDS}}
```

## Deploy

{{DEPLOY_STEPS}}

### Things that usually go wrong

| Problem | Fix |
|---------|-----|
| UI can't reach API (CORS error in the console) | Add the UI's public URL to the API's allowed origins |
| UI calls `localhost` after deploy | Set the API URL as an env var at build time (for Vite: `VITE_API_URL`) |
| First request is very slow | Free tiers sleep when idle. Say so in the README |
| Data disappears after redeploy | Free-tier disks are temporary. Fine for a take-home; say so in the README |
| LLM key in the browser bundle | Never. The key lives only in the API's env vars |

## Cut list (unless the brief asks for it)

Pretty UI · auth · a "real" database · a second LLM · tests beyond a few on the core logic

**Never cut:** {{NEVER_CUT}}
