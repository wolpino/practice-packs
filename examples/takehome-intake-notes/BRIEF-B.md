# Take-home brief · Run B · benefits check requests

*Made-up brief for practice. Written to read like the real thing.*

**Time:** 4 hours · **Submit:** a link to the running app, a link to the public API, and the GitHub repo.

## Background

We help specialty practices confirm a patient's insurance covers a service before the visit. Requests come in from schedulers as free-text messages in a shared inbox. A billing specialist reads each one and opens a task by hand.

## The problem

Build a small app where a billing specialist pastes a request, an LLM pulls out the key fields, the specialist checks and fixes them, and then saves it as a task. Open tasks show in a list, and a task can be marked done.

## What to build

1. A REST API to create, list and update tasks (at least: mark done).
2. An endpoint that takes raw request text and returns proposed fields: patient name, insurer, member ID, service requested, visit date.
3. A web UI: paste text → see proposed fields → edit → confirm to save, or cancel. A list of open tasks with a "done" button.
4. Nothing from the LLM is saved without the person confirming.
5. Deploy the API and the UI so we can use them from a public URL.
6. A README covering your architecture, your decisions, and what you'd do with more time.

## What we're looking for

- Decisions and execution on a short timeline. Not a perfect product.
- A README that explains what you built, what you chose and why, and what you'd do with more time.
- A deployed app we can click through.

## Sample input

```
hey can someone check benefits for Sam Rivera before 11/3?? MRI lumbar spine.
plan is Blue Meadow PPO, member # BMX-448120-02. thx -- front desk
```

## Notes

All data in this brief is made up. Use only made-up data in your app.
