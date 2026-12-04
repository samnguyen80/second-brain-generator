---
name: tool-evaluation
description: Compare tools or vendors before buying - requirements checklist, each candidate against it with a source for every claim, 12-month total cost, switching risk, then hand over to a decision brief. Use when the user says "compare tools", "which tool should we use", "evaluate vendor", "tool evaluation", "so sánh công cụ".
---

# Tool evaluation

## When to use

Before proposing a new paid tool or replacing one (for example a chat inbox, a shipping label tool, a stock sync add-on).

## Inputs

- The problem the tool should solve, in the business's words.
- Must-haves and nice-to-haves, budget range.
- Candidates Minh or the team found.

## Steps

1. Requirements as a checklist, split into must-have and nice-to-have. Confirm with the requesting team lead.
2. For each candidate, check each requirement. Every cell has a source: vendor page, trial result, sales quote, or "unknown". Vendor marketing claims are labeled "vendor claim".
3. Cost for 12 months: subscription, setup, per-order or per-user fees, staff hours to set up and run. Missing prices stay Missing.
4. Switching risk: data migration, staff training, lock-in, what happens if the vendor shuts down.
5. Shortlist at most 2, then run `decision-brief` for the CEO with the comparison attached.

## Output

`70-decisions/YYYY-MM-DD-tool-<short-name>.md`.

## Guardrails

- Do not sign up, start paid trials, or share company data with a vendor inside this workflow.
- New paid tools need CEO approval (see `ROLE-GUIDE.md`).
- No customer data in trial accounts without CEO approval.
