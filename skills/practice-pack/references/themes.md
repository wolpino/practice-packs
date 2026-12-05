# Themes: generic, industry, or company

The theme changes the **nouns, data and story**. It never changes the skills being drilled. A sort comparator is a sort comparator whether it's sorting support tickets or freight loads.

## Three levels

| Level | Where the words come from | Example |
|-------|---------------------------|---------|
| **Generic** | everyday business software: orders, users, tickets, invoices | "Sort the support queue" |
| **Industry** | the industry's core records and workflows | logistics → shipments, carriers, delivery windows |
| **Company** | the learner's own notes, the job description, the company's public docs and blog | "Their onboarding team said X takes three days; here's the report they'd want" |

## Getting a company theme right

1. **Read what the learner gives you first:** call notes, a recruiter email, the job description. These hold the best material: the problems the team actually talked about.
2. **Then the public stuff, if allowed:** the company's product pages, engineering blog, API docs. Prefer the learner's notes when the two disagree.
3. **Pull out:**
   - 3–6 **nouns** (the records they work with: provider, license, shipment, claim…)
   - 2–4 **workflows** (intake, review, approval, retry, reporting…)
   - any **pain points** someone mentioned ("login issues have 2–3 root causes", "API calls are too high")
   - the **stack** from the job description (language, framework, database)
4. **Map each pain point to an exercise.** Note it in the README table's Theme column so the learner can bring it up in the interview: "this is like the retry problem you mentioned."

## Rules

- **No real people's names** in exercises or data. Use made-up names. Don't quote what a named person said; paraphrase it as the team's problem.
- **Don't copy confidential material.** If the learner's notes describe the company's actual interview questions, don't recreate those questions. Build exercises that drill the same *skills* with different problems.
- **No real personal data**, even as samples. For health, finance or HR themes, add a line to the pack README: "All data is made up."
- **Company names stay in private packs.** If the pack is going somewhere public (like this repo's `examples/`), replace the company with its industry: "a healthcare credentialing company".

## Quick industry starters

| Industry | Nouns | Workflows that make good exercises |
|----------|-------|-----------------------------------|
| Healthcare admin | provider, license, claim, enrollment, prior auth | expiry windows, status rollups, matching records, intake → structured data |
| Fintech | account, transaction, ledger entry, payout | reconciliation, dedupe, currency rounding, daily totals |
| Logistics | shipment, carrier, stop, delivery window | ETA sorting, late-shipment reports, capacity rollups |
| Developer tools | build, deploy, flag, incident | retry with backoff, caching, log grouping, rate limits |
| E-commerce | order, SKU, cart, refund | inventory counts, discount rules, order status timelines |
| Support / ops | ticket, queue, SLA, escalation | priority sorting, SLA breach detection, repeat-issue grouping |
| HR / recruiting | candidate, req, interview, offer | pipeline counts, scheduling conflicts, stale-candidate reports |
