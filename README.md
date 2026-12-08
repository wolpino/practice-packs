# Practice packs

Small, runnable practice sets for coding interviews, plus an AI skill that makes new ones themed on any industry or company.

> **A note on how this was made:** I built these with Claude, starting from the practice
> material in my own interview prep. Every example passes its automated checks, but I
> haven't reviewed every line by hand. If something's off, please open an issue.

```
           ┌─────────────── pick a mode ───────────────┐
           │                                           │
   debug drills              build drills              take-home rehearsal
   broken code +             a prompt + an             a made-up brief, a plan,
   expected output           empty starter + tests     a coach, a deploy checklist
   "fix it"                  "write it, talk me        "build and ship a small
                              through it"               app in 4 hours"
           │                      │                           │
           └──── themed: generic · an industry · a specific company ────┘
```

## Try one now (2 minutes)

```bash
git clone https://github.com/wolpino/practice-packs.git && cd practice-packs/examples/debug-healthcare-python
./run.sh 1
```

You'll see what the program should print and what it actually prints. Guess the bug before you open the code. Then fix it and run `./run.sh 1 --check`.

| Example | Mode | Language |
|---------|------|----------|
| [debug-healthcare-python](examples/debug-healthcare-python/) | debug | Python |
| [build-support-typescript](examples/build-support-typescript/) | build | TypeScript + one Python |
| [takehome-intake-notes](examples/takehome-intake-notes/) | take-home | FastAPI + React, deployed |

Needs Python 3.9+ and Node 20+. Nothing else to install.

## Why it works

These came out of my own interview prep. A few things made the difference:

- **Guess before you read.** Debug drills show the expected vs actual output first. You practice forming a guess from evidence, which is most of what a debugging round tests.
- **One loop, every time.** Restate → example → plan → code → test → edge cases. After a few reps it runs on its own, even when you're nervous. See [CALM.md](skills/practice-pack/templates/shared/CALM.md).
- **Small on purpose.** 15–25 minutes each. Enough to finish, short enough to do one before work.
- **Themed on the job.** Exercises use the nouns and problems of the company you're interviewing with, so you walk in already thinking about their world, and you have things to talk about.
- **Same shape twice.** The take-home rehearsal runs the same app shape with two different briefs. The second run is where it starts to feel automatic.

## Make your own

### With Claude Code

```
/plugin marketplace add wolpino/practice-packs
/plugin install practice-pack@practice-packs
```

Then ask in plain words:

> Make me a debug pack in Python, themed on logistics, 6 exercises.

> Build drills in TypeScript themed on Acme Corp. Here's the job description: …

> Prep me for a 4-hour take-home. The recruiter said: …

It copies the scripts, writes the exercises, and runs `./verify.sh` to prove every exercise is broken (debug) or every starter fails and every answer passes (build) before handing it over.

### With other AI tools

See [PROMPT.md](PROMPT.md). Works with Cursor, Copilot, Codex, and with chat-only tools like ChatGPT.

## What you can change

| Option | Choices |
|--------|---------|
| Mode | debug · build · take-home |
| Language | Python · TypeScript · both |
| Theme | generic · an industry · a company (give it your notes or the job description) |
| Size | how many exercises, how hard, how many minutes each |

## How it's built

```
skills/practice-pack/
  SKILL.md        what the AI follows
  references/     one guide per mode, plus themes and writing style
  templates/      the scripts every pack shares (copied, never rewritten)
examples/         three finished packs
scripts/          check-all.sh: verifies every example
```

The scripts are fixed. The AI writes only the content: problems, data, bugs, tests, hints and briefs. That keeps every pack working the same way.

## Contributing

New example packs and new bug types are welcome. Run `scripts/check-all.sh` before opening a PR.
