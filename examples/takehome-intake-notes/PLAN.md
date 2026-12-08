# Plan · Intake notes

## Milestones

Small ones, in order. Each one leaves you with something that works, so you can stop at any of them and still submit.

| # | Milestone | Done when |
|---|-----------|-----------|
| M1 | API alive | `GET /health` and basic create/list work locally |
| M2 | UI talks to API | The UI lists and creates items against your local API |
| M3 | The core workflow | Paste a note → Extract → edit fields → Confirm creates an item; Cancel creates nothing |
| M4 | Deployed | Both public URLs work from your phone or a private window |
| M5 | README + submit | Decisions table filled in; links sent |

## Setup

```bash
# API
mkdir backend && cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install fastapi uvicorn
uvicorn main:app --reload          # http://localhost:8000/docs

# UI (new terminal, from the repo root)
npm create vite@latest frontend -- --template react-ts
cd frontend && npm install && npm run dev
```

## Deploy

1. Push the repo to GitHub with `backend/` and `frontend/` folders.
2. **API:** on Render, create a Web Service from the repo. Root directory `backend`. Start command `uvicorn main:app --host 0.0.0.0 --port $PORT`. Add your LLM key as an env var. Check the current settings against [Render's FastAPI guide](https://render.com/docs/deploy-fastapi).
3. **UI:** create a Static Site. Root directory `frontend`, build `npm install && npm run build`, publish `dist`. Set `VITE_API_URL` to the API's public URL. See [Render static sites](https://render.com/docs/static-sites).
4. Add the UI's public URL to the API's CORS allowed origins. Redeploy the API.
5. Open the UI on your phone and run the whole demo path once.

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

**Never cut:** a person confirms before the LLM's output is saved · no secrets in the UI · fake data only · an honest README · sending the links
