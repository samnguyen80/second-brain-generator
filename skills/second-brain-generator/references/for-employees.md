# Creating brains for employees

Use this when the owner (or a manager) creates brains for team members.

## Order of work

1. Build the owner's business profile once. If a brain already exists for the owner, reuse its `ABOUT-BUSINESS.md` as the starting point instead of asking round 1 again. Ask: "Is the business information in <path> still correct?"
2. For each employee, run rounds 2, 3, 5 of the interview (position, main tasks, permitted documents), then ask the owner for the decision limits (see below). Round 4 personal questions (how to address, preferred detail level) are left Missing for the employee.
   Business numbers the owner may not want to share (revenue, margin, cash) are left out of the employee's `ABOUT-BUSINESS.md` unless the owner says otherwise; say "Staff version" at the top.
3. Generate one folder per employee: `<base-folder>/<business-slug>-<role-slug>-<initials-or-code>`. Never put two people in one brain.
4. Produce a short handover note (`HANDOVER.md` at the folder root, from `templates/<lang>/HANDOVER.md`) that the owner gives to the employee: what the brain is, what to fill in first, the write zones, and who to ask.

## What goes in, what stays out

| Put in the employee's brain | Keep out |
|---|---|
| Business facts the employee is allowed to know | Salaries, bonuses, other staff evaluations |
| Policies, price list, procedures they use | Owner's private notes, investor or bank documents |
| Their role, tasks, outcomes | Customer personal data (phone, address, ID) |
| Decision limits: what they decide alone, what needs approval | Passwords, keys, admin accounts |

Ask the owner to confirm the documents list for each employee separately. A document allowed for the Marketing brain is not automatically allowed for CS.

## Decision limits

In each employee's `ROLE-GUIDE.md`, add a "Decision limits" section, filled only with what the owner states:

- May decide alone: ...
- Needs manager approval: ...
- Needs owner approval: ...

If the owner does not state limits, write "Missing - ask your manager" and make the decision-brief workflow end with "send to <manager role> for approval".

## Handover

Tell the owner:

1. The employee should read `SETUP.md`, then fill the Missing items in `ABOUT-ME.md`.
2. The employee owns their brain after handover. The owner should not read it without agreement; shared knowledge belongs in shared documents, not in personal brains.
3. When policies change, update the file in each brain's `40-sources/`, or keep policies in one shared folder and point to it.
