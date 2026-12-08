# Use it without Claude Code

Two ways, depending on your tool.

## A. An AI coding tool that can read files (Cursor, Copilot, Codex, Windsurf…)

Clone this repo, open it in your tool, and paste:

```
Read skills/practice-pack/SKILL.md and follow it exactly. Its references/
and templates/ folders are next to it.

I want: <debug | build | takehome> drills
Language: <python | typescript | both>
Theme: <generic | an industry, e.g. "logistics" | a company, e.g. "Acme Freight">
How many: <6>
Put it in: <folder>

<Optional: paste a job description, recruiter email, or your call notes here.>
```

The tool copies the scripts from `templates/`, writes the exercises, and runs `./verify.sh` to prove every exercise works.

## B. A chat-only tool (ChatGPT, Claude.ai, Gemini…)

These can't copy files, so use the scripts from this repo and let the chat write only the exercises.

1. Copy a starting folder:

   ```bash
   cp -R skills/practice-pack/templates/debug my-pack        # or build
   cp skills/practice-pack/templates/shared/CALM.md my-pack/
   ```

2. Paste this into the chat, followed by the contents of `skills/practice-pack/references/debug.md` (or `build.md`) and `references/themes.md`:

   ```
   You're writing exercises for an interview practice pack. The scripts already
   exist; write only the exercise files described in the guide below, one file
   per code block, each headed with its path. Follow the guide's quality bar.

   Mode: <debug | build>
   Language: <python | typescript>
   Theme: <generic | industry | company + notes>
   How many: <6>
   ```

3. Save each file it gives you at the path shown, then run `./verify.sh`. If something fails, paste the output back into the chat and ask it to fix the exercise.

For a take-home rehearsal, paste `references/takehome.md` and the files in `templates/takehome/`, and ask it to fill in every `{{PLACEHOLDER}}`.
