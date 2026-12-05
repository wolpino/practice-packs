# The first 15 minutes

**Goal:** turn an unknown brief into a must / should / cut list. It's a filter, not a script. Being nervous is fine; this is the steady path.

## 1. Before any code ideas (5 min)

Write these at the top of a scratch note:

1. **What do I submit?** (usually public URLs + GitHub)
2. **Hard rules?** (languages, host, "don't use X", time limit)
3. **One sentence:** what must a reviewer be able to *do* in the app?

If you can't answer #3 yet, keep reading the brief. Don't scaffold.

## 2. Map their words to your practiced shape

```
messy note → LLM proposes fields → person edits + confirms → save → list
```

| If the brief says… | You build… |
|---------------------|------------|
| Automation / LLM / "extract structure" | the shape above |
| Public API + frontend | your locked stack, two services |
| A language you didn't practice | the same shape in that language; keep everything else the same |
| "Production-ready" on a short timeline | one complete thin slice + an honest README |
| Auth | a simple API key only if it's a must; otherwise skip it and explain why |
| One deployable | one service is fine if allowed; note the tradeoff |

## 3. Fill this table (10 min) and keep it open

| Priority | Item | In the brief? | Shipping today? |
|----------|------|---------------|-----------------|
| MUST | Public app reachable | | |
| MUST | The core demo path works end to end | | |
| MUST | GitHub + README | | |
| MUST | (brief-specific) | | |
| SHOULD | Input validation, a health endpoint | | |
| SHOULD | Error states in the UI | | |
| CUT | Pretty UI | default cut | |
| CUT | Auth | default cut | |

## 4. Then scaffold

Start with milestone M1 in PLAN.md. Nothing else until it works.
