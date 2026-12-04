---
name: change-plan
description: Plan a change to the website, sales platform, inventory sync, integration, or devices before touching production - expected result, pre-checks and backup, procedure, verification, rollback, timing, who to inform, who approves. Use when the user says "plan this change", "change plan", "before I change", "rollback plan", "lập kế hoạch thay đổi".
---

# Change plan

## When to use

Before any change to a live system that can affect orders, payments, stock, or what customers see.

## Inputs

- What to change and why (link to the incident or request).
- The system (from `40-sources/systems-overview.md`).
- Who is affected: channels, stores, teams.

## Steps

1. Change and expected result, in two lines. How we will know it worked (a number or an observable check).
2. Pre-checks: current settings recorded (screenshot or export), backup if the platform allows, a test on a single product or a test store if available.
3. Procedure: numbered steps, each with the expected screen or output.
4. Verification: what to check right after, and again after 24 hours.
5. Rollback: exact steps to return to the recorded settings, and the trigger to roll back (for example, orders stop syncing for more than 10 minutes).
6. Timing: low-traffic window; never during a livestream or campaign launch. Who to inform before and after.
7. Approval: who must approve, based on the decision limits in `ROLE-GUIDE.md`.

## Output

`20-drafts/change-<short-name>.md`. Status stays `draft` until the approver says yes in writing.

## Guardrails

- Never run a step on a live system inside this workflow. The plan is a document; Minh executes after approval.
- Vendor documentation claims are labeled as such, with the link or page name Minh provides; untested behavior is an Assumption.
- No passwords or API keys in the plan; refer to "the admin account in the password manager".
