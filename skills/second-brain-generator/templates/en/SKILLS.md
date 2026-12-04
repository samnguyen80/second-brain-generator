# Workflow catalog

Workflows live in `.claude/skills/`. In Claude Code type `/` to list them, or say a trigger phrase. In Claude Cowork/Desktop say "follow `.claude/skills/<name>/SKILL.md`".

| Workflow | What it does | When to use | Saves to |
|---|---|---|---|
| `decision-brief` | Decision brief: problem, facts, options, trade-offs, conditional recommendation, user decides | Choosing between directions | `70-decisions/` |
{{SKILL_ROWS}}

Add a workflow: create `.claude/skills/<workflow-name>/SKILL.md` with the same skeleton (When to use, Inputs, Steps, Output, Guardrails), then add a row here and in `CLAUDE.md`.
