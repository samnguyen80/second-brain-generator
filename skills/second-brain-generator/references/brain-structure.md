# Brain structure

Every generated brain has this layout. Folder names are ASCII and identical in English and Vietnamese brains so workflows can rely on fixed paths. File contents follow the brain language.

```
<brain-folder>/
├── CLAUDE.md                 # agent working rules (read first every session)
├── AGENTS.md                 # exact copy of CLAUDE.md for Codex
├── ABOUT-BUSINESS.md         # business context, labeled Fact / Assumption / Missing
├── ABOUT-ME.md               # the person: role, focus, how to work with them
├── ROLE-GUIDE.md             # role purpose, chosen tasks, outcomes, answer style
├── SKILLS.md                 # list of workflows and when to use them
├── SETUP.md                  # setup guide for the user (always Vietnamese)
├── CHATGPT-PROJECT.md        # how to use this brain in a ChatGPT Project
├── HANDOVER.md               # only when the brain is created for an employee
├── .gitignore
├── .claude/
│   ├── settings.json         # Claude Code permissions: write zones, denies
│   └── skills/
│       ├── decision-brief/SKILL.md
│       └── <workflow-id>/SKILL.md   # one per chosen task
├── .agents/
│   └── skills/                # exact copy of .claude/skills for Codex
├── 00-inbox/                 # quick capture        (write zone)
├── 10-daily/                 # daily and weekly notes (write zone)
├── 20-drafts/                # drafts for the user to review and send (write zone)
├── 30-projects/              # ongoing projects     (read-only at start)
├── 40-sources/               # permitted documents  (read-only)
├── 70-decisions/             # decision briefs and decisions (write zone)
└── 90-reference/
    └── templates/
        └── decision-brief.md
```

Each folder (except `.claude/`) has a short `README.md` (1 to 3 lines) saying what goes there and whether the assistant may write there.

## Write zones

At start the assistant may create and edit files only in:

- `00-inbox/`
- `10-daily/`
- `20-drafts/`
- `70-decisions/`

Read-only at start: `ABOUT-*.md`, `ROLE-GUIDE.md`, `CLAUDE.md`, `SKILLS.md`, `30-projects/`, `40-sources/`, `90-reference/`, `.claude/`. The assistant may propose edits to these files and show the change, and applies it only after the user says yes. The user widens the zone by editing the "Write zones" section of `CLAUDE.md`.

In Claude Code, `.claude/settings.json` allows edits in the write zones without prompting; any other edit asks the user. In Codex, `AGENTS.md` carries the same rules but does not grant filesystem permissions. In Claude Cowork/Desktop there are no such hooks, so `CLAUDE.md` states the rule and the assistant follows it. In ChatGPT Project, the user uploads selected files and saves proposed changes themselves.

## Naming

- Files: lowercase ASCII, words joined by hyphens, date first when dated: `2026-12-01-q1-priority.md`.
- Weekly notes: `YYYY-Www-<type>.md`, for example `2026-W49-weekly-review.md`.
- People and customers in notes: role or code, not full names or phone numbers: `customer-a`, `staff-01`.

## Labels

| English | Vietnamese | Meaning |
|---|---|---|
| Fact (source) | Dữ kiện (nguồn) | confirmed by the user, the website, or a permitted document |
| Assumption | Giả định | inferred, needs confirmation |
| Missing | Còn thiếu | not known yet |

Use these labels in `ABOUT-BUSINESS.md`, decision briefs, and any workflow output that contains numbers or claims.
