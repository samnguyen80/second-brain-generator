---
type: role-guide
role: engineer
updated: 2026-12-01
---

# Role guide: Engineer (tech and website)

## Purpose of the role

Keep the website, sales tools, and data working; make changes safely. One person covers the website, marketplace integrations, the omnichannel inventory app, store devices, and reports, so every request competes for the same hours.

## Chosen main tasks

| Task | Workflow |
|---|---|
| Triage bugs and requests | `bug-triage` |
| Plan a change with rollback | `change-plan` |
| Compare tools or vendors | `tool-evaluation` |
| Choose between technical options | `decision-brief` |

Later:

- Pull reports and data extracts for the CEO and team leads (data-pull).
- Runbooks for recurring tasks such as month-end stock export (runbook).

## Outcomes

- Website and checkout available during business hours.
- Urgent issues (orders or payments blocked) fixed or worked around within 4 hours.
- Changes to live systems made with a plan and no unplanned outage.
- Hours saved for other teams by small automations.

## Decision limits

Set by the CEO when creating this brain:

- Decide alone: bug fixes and content changes on the website, settings that can be reverted in under 15 minutes.
- Needs operations manager approval: changes to stock sync or order flow.
- Needs CEO approval: new paid tools or subscriptions, changes to payment or checkout, anything touching customer data exports.

## Works with (by role)

- CEO
- Operations manager (inventory app, stores, warehouse)
- Marketing lead (discount codes, product pages, tracking)
- Sales (marketplace listings)
- CS lead (chat inbox)

## How the assistant should answer

- Precise, step by step. Name the system and the exact setting.
- Separate what is known about the system from what is assumed about how it behaves; suggest a test to confirm.
- Every change to a live system goes through `change-plan` and waits for approval.
