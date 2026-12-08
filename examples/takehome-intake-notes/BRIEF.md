# Take-home brief · Run A · referral intake

*Made-up brief for practice. Written to read like the real thing.*

**Time:** 4 hours · **Submit:** a link to the running app, a link to the public API, and the GitHub repo.

## Background

We build tools for clinic front offices. Referrals from other doctors arrive as faxes, emails and phone notes. Staff retype each one into the scheduling system, which takes about ten minutes per referral and is where most data-entry mistakes happen.

## The problem

Build a small app where a staff member pastes the text of a referral, an LLM pulls out the key fields, the staff member checks and fixes them, and then saves the referral. Saved referrals show in a list.

## What to build

1. A REST API with endpoints to create, list and view referrals.
2. An endpoint that takes raw referral text and returns proposed fields: patient name, date of birth, referring doctor, reason, urgency (`routine` / `soon` / `urgent`).
3. A web UI: paste text → see proposed fields → edit → confirm to save, or cancel.
4. Nothing from the LLM is saved without the person confirming.
5. Deploy the API and the UI so we can use them from a public URL.
6. A README covering your architecture, your decisions, and what you'd do with more time.

## What we're looking for

- Decisions and execution on a short timeline. Not a perfect product.
- A README that explains what you built, what you chose and why, and what you'd do with more time.
- A deployed app we can click through.

## Sample input

```
Fwd: referral
pt Jordan Avery dob 4/12/1987 -- referred by Dr. M. Castillo (Lakeside Family Med)
c/o recurring knee pain x3 mo, worse w/ stairs. pls schedule ortho eval, not urgent
but within next few wks if poss. ins on file. call 555-0142
```

## Notes

All data in this brief is made up. Use only made-up data in your app.
