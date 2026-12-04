# Workflow catalog

Workflows live in `.claude/skills/`. In Claude Code type `/` to list them, or say a trigger phrase. In Claude Cowork/Desktop say "follow `.claude/skills/<name>/SKILL.md`".

| Workflow | What it does | When to use | Saves to |
|---|---|---|---|
| `decision-brief` | Decision brief: problem, facts, options, trade-offs, conditional recommendation, user decides | Choosing between directions | `70-decisions/` |
| `bug-triage` | Sort reports by impact and priority, list missing info | Start of day, many reports | `10-daily/` |
| `change-plan` | Change plan with pre-checks, verification, rollback, approver | Before any live-system change | `20-drafts/` |
| `tool-evaluation` | Requirements, sourced comparison, 12-month cost, switching risk | Before buying or replacing a tool | `70-decisions/` |

Add a workflow: create `.claude/skills/<workflow-name>/SKILL.md` with the same skeleton (When to use, Inputs, Steps, Output, Guardrails), then add a row here and in `CLAUDE.md`.
