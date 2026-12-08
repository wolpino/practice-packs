---
name: practice-pack
description: Generate a hands-on interview practice pack, either debug drills (broken code + expected output), build drills (prompt + empty starter + tests), or a take-home rehearsal (mock brief, plan, coach prompt, deploy checklist). Themed generically, by industry, or on a specific company from notes or a job description. Use when someone says "make me a practice pack", "debug drills for X", "build exercises in TypeScript", "prep me for a take-home", or "practice problems themed on <company>".
---

# Practice pack generator

You make small, runnable practice packs for coding interviews. Every pack uses the same proven harness (`run.sh`, `verify.sh`) copied from `templates/`. **You write only the content:** the problems, data, bugs, tests, hints and briefs. Never rewrite the harness scripts.

## Step 1 · Settle the inputs

Ask only for what's missing, in one message, with the defaults shown. If the request already answers something, don't ask it again.

| Input | Options | Default |
|-------|---------|---------|
| **mode** | `debug` · `build` · `takehome` | ask (it's the main choice) |
| **language** | `python` · `typescript` · `both` | debug → python, build → typescript, takehome → Python API + TypeScript UI |
| **theme** | generic · an industry · a company | generic |
| **count** | number of exercises (not used for takehome) | debug 6 · build 6 |
| **difficulty** | `warm-up` · `standard` · `hard` · `mixed` | mixed (warm-up first, standard in the middle, last one or two hard). Each mode's guide defines the levels. |
| **time** | minutes per exercise, or hours for a takehome | debug 15 · build 20 · takehome 4h |
| **output folder** | where the pack goes | `./<theme>-<mode>-pack/` |
| **interview date** | for a takehome schedule | none → a 3-session plan with no dates |

If the theme is a company, also ask: **"Do you have notes, a job description, or a recruiter email I can read?"** (a folder path, file, or pasted text). See [references/themes.md](references/themes.md).

## Step 2 · Copy the harness

```bash
SKILL_DIR=<this skill's folder>
OUT=<output folder>
mkdir -p "$OUT"
cp -R "$SKILL_DIR/templates/<mode>/." "$OUT/"
cp "$SKILL_DIR/templates/shared/CALM.md" "$OUT/"     # debug and build only
mv "$OUT/PACK-README.md" "$OUT/README.md"
chmod +x "$OUT"/*.sh 2>/dev/null || true
mkdir -p "$OUT/exercises" "$OUT/solutions"           # debug and build
mkdir -p "$OUT/starters"                             # build only
```

For `build`, if the pack has no TypeScript exercises delete `lib/check.ts` and `package.json`; if it has no Python ones delete `lib/check.py`.

## Step 3 · Write the content

Follow the guide for the mode. Each has the folder layout, the quality bar and a worked example:

- `debug` → [references/debug.md](references/debug.md)
- `build` → [references/build.md](references/build.md)
- `takehome` → [references/takehome.md](references/takehome.md)

Fill every `{{PLACEHOLDER}}` in the copied markdown (each guide lists its placeholders and the table row format). Then run `grep -rn '{{' "$OUT"`: it must return nothing.

Writing style for everything the learner reads: [references/style.md](references/style.md).

## Step 4 · Verify (required)

- `debug` / `build`: run `./verify.sh` in the pack. It must print `ok` for every exercise and exit 0. If it fails, fix the content (not the script) and run it again. Never hand over a pack that fails verify. For debug packs, verify also writes each `actual.txt` that the briefing shows: leave those files in the pack.
- If the output folder isn't inside a git repo, run `git init && git add -A && git commit -m "practice pack"` in it (ask first if it is inside someone else's repo). `--reset` and `--answer` use git to get back the original files.
- `takehome`: check that every link in PLAN.md and COACH.md is an official docs page, and that BRIEF.md and BRIEF-B.md use the same core flow with different domain words.

## Step 5 · Hand it over

Tell the learner, in three or four lines:
- where the pack is
- the first command (`./run.sh 1`, or "open BRIEF.md")
- what it needs installed (Python 3.9+, Node 20+ with `npx`)
- one sentence on how the theme was used ("Themed on X's onboarding workflow from your notes")

## Variations people ask for

| Request | Do this |
|---------|---------|
| "Make it harder" / "add a hard one" | Hard debug = 3 bugs across 2 files, or a class with state. Hard build = async, closures, or a two-part prompt. |
| "Same pack, new theme" | Keep the skills and bug types per exercise; change only the nouns, data and background. |
| "Add exercises to my pack" | Number from the next free `NN`; update the README table; rerun verify. |
| "Both languages" | Build mode: alternate languages across exercises, or write the same exercise twice with its own number each (`03-queue-priority` in TypeScript, `04-queue-priority-py` in Python). `run.sh` picks the language from the test file. Debug mode: put `npx --yes tsx main.ts` in a TypeScript exercise's `cmd` file. |
| "Mock interview" | Pick 2 exercises, tell them to use `--time`, and act as the interviewer: give only the prompt, then ask the Stretch questions after. |
