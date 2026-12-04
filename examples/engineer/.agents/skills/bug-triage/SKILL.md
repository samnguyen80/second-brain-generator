---
name: bug-triage
description: Sort bug reports and requests from staff and customers - restate with steps to reproduce, impact on orders and money, priority, likely area (as an assumption), and missing information. Use when the user says "triage", "sort these bugs", "what should I fix first", "bug triage", "xếp lỗi", "lỗi nào sửa trước".
---

# Bug triage

## When to use

Start of day, or when several reports arrive at once (chat messages, screenshots, notes from stores).

## Inputs

- Reports pasted by Minh or saved in `00-inbox/`.
- `40-sources/systems-overview.md` to map each report to a system.

## Steps

1. Restate each report in one line: what is wrong, where (system, page, channel), since when.
2. Steps to reproduce. If the report does not allow it, list the questions to ask the reporter.
3. Impact: are orders, payments, or stock affected? How many customers or orders (Fact if counted, Assumption if estimated)?
4. Priority:
   - Urgent: orders, payments, or stock blocked or wrong now.
   - This week: a workaround exists, or a campaign depends on it.
   - Later: cosmetic or rare.
5. Likely area or cause, labeled Assumption, with the quickest check to confirm.
6. Group duplicates. Flag anything that needs a change to a live system: it goes to `change-plan`.

## Output

`10-daily/YYYY-MM-DD-triage.md` with one table: issue, system, impact, priority, next step, missing info.

## Guardrails

- Ask for logs or screenshots instead of guessing causes.
- No customer phone numbers or addresses in the notes; use order codes.
- Triage does not change anything on live systems.
