---
name: second-brain-generator
description: Create a personal "second brain" folder for a business owner or an employee - business context, role context, agent working rules (CLAUDE.md and AGENTS.md), and role-specific workflows including a decision-brief workflow. Interviews the user on 5 input groups (business name, industry, website, position, main tasks picked from suggestions) plus permitted documents and the brain output language (English or Vietnamese), then writes a ready-to-use folder for Claude Desktop/Cowork, Claude Code, Codex, or a ChatGPT Project. Use when the user says "create a second brain", "second brain generator", "set up a brain for me", "make a brain for my employee", "tạo second brain", "tạo brain cho tôi", "tạo brain cho nhân viên", "/second-brain-generator", or wants an AI assistant that keeps their business and role context, even if they do not say "second brain".
---

# Second Brain Generator

Build a second brain folder: a set of markdown files that give an AI assistant the business context, the role context, the working rules, and the repeatable workflows for one person. The folder works in Claude Desktop/Cowork, Claude Code, Codex (CLI or app), and ChatGPT Desktop Projects.

This file and everything under `references/` are operating instructions, written in English. The brain you generate is written in the language the user picks (English or Vietnamese). The user setup guide `SETUP.md` inside every generated brain is always Vietnamese, because this generator is distributed to Vietnamese SME owners.

## When to use

- A business owner wants a brain for themself (most common first run).
- A business owner or manager creates brains for employees, one per person.
- Someone wants to rebuild a brain after the business or role changed (generate into a new folder, then compare; never overwrite).

## Non-negotiable principles

These four rules go into every generated brain and also govern how you run this skill.

1. Facts are separated from assumptions. Every statement about the business or the person is labeled: Fact (with its source: "user said", "website", "document <name>"), Assumption (your inference, to be confirmed), or Missing (not known yet). Never fill a gap with a plausible invention. An empty field is better than a wrong one.
2. The user keeps the final decision and approves every action. The brain recommends; the user decides. Anything that leaves the folder (sending a message, email, post, order, payment, publishing, pushing to git) needs the user's explicit approval each time.
3. Writes start inside an allowed zone. At first the assistant may only create or edit files in `00-inbox/`, `10-daily/`, `20-drafts/`, `70-decisions/`. Everything else is read-only until the user widens the zone in `CLAUDE.md`. This skill itself only writes inside the target folder the user approved.
4. Only permitted documents. Use only documents the user says they are allowed to share. Do not copy personal data (ID numbers, bank accounts, salaries, customer phone numbers), passwords, or API keys into the brain. If a document contains them, ask the user for a cleaned version or leave it out.

## Inputs

Read `references/interview.md` for the exact question script. Summary:

| Group | Input | Required |
|---|---|---|
| 1 | Business name | yes |
| 2 | Industry (pick from list, or describe) | yes |
| 3 | Website or main sales page | optional ("none" is a valid answer) |
| 4 | Position of the brain owner | yes |
| 5 | Main tasks, picked from role and industry suggestions (3 to 5) | yes |
| + | Permitted documents (files the user may share) | optional |
| Output setting | Brain language: English or Vietnamese | yes |

Language is an output setting, not a sixth input group. Ask it first so every later artifact is in the right language.

## Workflow

### Step 0 - Who is this brain for

Ask one question: "Is this brain for you, or for someone on your team?"

- For me: phrase questions in second person.
- For an employee: the person running the skill (usually the owner) answers in third person. Unknown personal details stay Missing for the employee to fill later. Read `references/for-employees.md` before continuing; it covers reuse of the business profile, what not to put in an employee's brain, and the handover.

If the tool supports structured questions (for example `AskUserQuestion` in Claude Code), use it, max 4 options per question. Otherwise ask in chat with numbered options. Never ask more than 4 questions in one message.

### Step 1 - Brain language

Ask: English or Vietnamese. Record it as `LANG`. From here on, write every generated file in `LANG`, except `SETUP.md` (always Vietnamese). Talk to the user in the language they use with you.

If `LANG` is Vietnamese, write with full diacritics, never without them. Folder names stay as in `references/brain-structure.md` (ASCII, same for both languages) so workflows can rely on fixed paths.

### Step 2 - The 5 input groups

Follow `references/interview.md` rounds 1 to 3:

1. Round 1: business name, industry, website.
2. If a website was given and you can browse: read the home page and about/contact pages only. Extract what the business sells, channels, locations, positioning. Label each item `Fact (website, <date read>)`. If you cannot browse, say so and mark the website content as Missing. Do not guess from the domain name.
3. Round 2: position. Map it to one of the 6 base roles in `references/role-catalog.md` (CEO, Manager, Marketing, Sales, Engineer, CS). If none fits, pick the closest base role, say which one, and adjust names.
4. Round 3: main tasks. Show the suggestion list for the role, adapted to the industry (see `references/role-catalog.md`). User picks 3 to 5 and may add their own. Each picked task maps to a workflow in `references/workflow-library.md`.

### Step 3 - Context round (optional, skippable)

Ask the short context questions in `references/interview.md` round 4 (size, channels, current top 3 goals, the decision they are facing now, how they want the assistant to talk). Every skipped answer becomes Missing. Do not push more than once.

### Step 4 - Permitted documents

Ask which documents the user is allowed to give the brain (price list, return policy, org chart, brand guide, last month's report). For each one:

- Confirm the user may share it.
- Scan for sensitive data (principle 4). If found, stop and ask for a cleaned copy.
- Plan to copy it into `40-sources/` with a one-line entry in `40-sources/README.md` (name, what it is, date, who provided it).

Never read files outside what the user points to.

### Step 5 - Confirm before writing

Show a short summary in the user's language:

- Business: name, industry, website, and the facts you have (with sources).
- Owner and role, chosen tasks, the workflows that will be created.
- Missing items you will leave blank.
- Target folder path. Default: `./<business-slug>-<role-slug>-brain` next to where the skill runs, or `~/second-brain/<person-slug>` if the user prefers.

Ask for approval. If the folder exists, stop and ask for another path. Never overwrite or merge into an existing folder.

### Step 6 - Generate the folder

Build exactly the layout in `references/brain-structure.md`. File sources:

| File | Source |
|---|---|
| `CLAUDE.md` | `templates/<lang>/CLAUDE.md`, fill placeholders, add the workflow table for the chosen tasks |
| `AGENTS.md` | byte-for-byte copy of the completed `CLAUDE.md`; `CLAUDE.md` is the single source while generating, so Claude and Codex rules cannot drift |
| `ABOUT-BUSINESS.md` | `templates/<lang>/ABOUT-BUSINESS.md`, every line labeled Fact / Assumption / Missing |
| `ABOUT-ME.md` | `templates/<lang>/ABOUT-ME.md` |
| `ROLE-GUIDE.md` | `templates/<lang>/ROLE-GUIDE.md` plus the role block from `references/role-catalog.md`, filtered to the chosen tasks |
| `SKILLS.md` | `templates/<lang>/SKILLS.md`, one row per generated workflow |
| `SETUP.md` | `templates/vi/SETUP.md` (always Vietnamese) |
| `CHATGPT-PROJECT.md` | `templates/vi/CHATGPT-PROJECT.md` (always Vietnamese): instructions for opening this brain in a ChatGPT Project |
| `.claude/skills/decision-brief/SKILL.md` | `templates/<lang>/decision-brief.SKILL.md`, always included, copied unchanged |
| `HANDOVER.md` (employee brains only) | `templates/<lang>/HANDOVER.md` |
| `.claude/skills/<workflow>/SKILL.md` | one per chosen task, written from `references/workflow-library.md` |
| `.agents/skills/` | a complete copy of `.claude/skills/` for Codex; keep each paired `SKILL.md` byte-for-byte identical |
| `.claude/settings.json`, `.gitignore` | `templates/common/` |
| `90-reference/templates/decision-brief.md` | `templates/<lang>/decision-brief-note.md` |
| folder `README.md` files | one or two lines each, in `LANG` |

`templates/<lang>`: use `en` or `vi`. Templates only exist for these two languages.

Placeholders in templates:

| Placeholder | Fill with |
|---|---|
| `{{BUSINESS_NAME}}`, `{{INDUSTRY}}`, `{{WEBSITE}}` | interview round 1 |
| `{{WEBSITE_LABEL}}` | `Fact (user said)`, or `Missing` when the user has no website |
| `{{OWNER_LABEL}}` | the name or form of address the user gave; otherwise the role ("the CEO") |
| `{{ROLE_ID}}`, `{{ROLE_LABEL}}`, `{{JOB_TITLE}}` | interview round 2 |
| `{{ROLE_PURPOSE}}`, `{{OUTCOMES}}`, `{{ANSWER_STYLE}}` | the role block in `role-catalog.md`, adapted to the industry |
| `{{TASK_BULLETS}}`, `{{TASK_ROWS}}` | the chosen tasks, with their workflow ids |
| `{{WORKFLOW_ROWS}}` | one row per workflow: trigger phrases and SKILL.md path |
| `{{SKILL_ROWS}}` | one row per workflow: name, what it does, when, where it saves |
| `{{ADDRESS_STYLE}}` | round 4.5 answer, or "Ask the user how they want to be addressed." |
| `{{TODAY}}` | today's date, `YYYY-MM-DD` |
| `{{MANAGER_LABEL}}` | `HANDOVER.md` only: the role the employee reports to |

Leave a field empty when you cannot fill it, so the user sees what is missing. Never leave a `{{...}}` placeholder in a generated file.

Complete examples of generated brains (one per base role, for a fictional fashion shop) live in the `examples/` folder of the repository that ships this skill. Use them as the target for tone, length, and level of detail.

Writing workflows from the library:

- Keep the library structure: When to use, Inputs, Steps, Output, Guardrails.
- Replace generic nouns with the user's industry words (for fashion: SKU, collection, size exchange; for F&B: menu item, outlet, food cost; for events: event, quotation, vendor; for printing: job, proof, print run; for manufacturing: work order, batch, defect rate).
- Every workflow that produces something for outside the folder ends with "draft only, the user reviews and sends".
- Every workflow that uses numbers says where numbers come from and marks estimates as Assumption.
- Frontmatter `description` lists trigger phrases in `LANG` and in English.

Do not invent business numbers, staff names, customer names, prices, or policies. If a workflow needs a policy the user did not give (for example a return policy), write the workflow so it asks for the policy file and refuses to answer from memory.

### Step 7 - Verify before handing over

Run this checklist on the generated folder and fix anything that fails:

- [ ] Every file in `references/brain-structure.md` exists; no extra top-level files (except `HANDOVER.md` when the brain is for an employee).
- [ ] No `{{...}}` placeholder left in any file.
- [ ] `ABOUT-BUSINESS.md`: each item has a label; no unlabeled numbers.
- [ ] No content you could not trace to the interview, the website, or a permitted document.
- [ ] `CLAUDE.md` contains the four principles, the write zone list, and the workflow table.
- [ ] `AGENTS.md` is byte-for-byte identical to `CLAUDE.md`.
- [ ] `CHATGPT-PROJECT.md` exists and explains that ChatGPT Project uses uploaded files and cannot edit the local folder directly.
- [ ] `.claude/skills/decision-brief/SKILL.md` exists.
- [ ] `.agents/skills/decision-brief/SKILL.md` exists and matches its `.claude/` counterpart.
- [ ] Each chosen task has exactly one workflow folder with a valid `SKILL.md` frontmatter (`name`, `description`).
- [ ] No passwords, keys, ID numbers, bank details, or personal phone numbers anywhere (search the folder).
- [ ] Vietnamese files have full diacritics.

Optional: if `git` is available and the user agrees, run `git init` and make one local commit. Never add a remote and never push.

### Step 8 - Handover report

Tell the user, in their language, in under 15 lines:

1. Folder path.
2. What was created: context files, workflows (names), sample templates.
3. Missing items they should fill in `ABOUT-BUSINESS.md` and `ABOUT-ME.md`.
4. How to open it: Claude Code (`cd <folder>` then `claude`), Codex (`cd <folder>` then `codex`), Claude Cowork/Desktop (select the folder), or ChatGPT Project (follow `CHATGPT-PROJECT.md`), details in `SETUP.md`.
5. A first task to try: run the decision brief on one real decision they face now.

## References

- `references/interview.md` - question script, rounds 1 to 4, wording in EN and VI.
- `references/role-catalog.md` - 6 base roles, suggested tasks per role, industry variants.
- `references/workflow-library.md` - the workflows a task can map to, with steps and guardrails.
- `references/brain-structure.md` - folder layout, write zones, file naming.
- `references/for-employees.md` - creating brains for team members.
- `templates/` - file templates in `en/`, `vi/`, and `common/`.
