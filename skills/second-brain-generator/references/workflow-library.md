# Workflow library

Each chosen task becomes one skill folder `.claude/skills/<workflow-id>/SKILL.md` in the generated brain. Write it in the brain language, with the industry's own words, using this skeleton:

```markdown
---
name: <workflow-id>
description: <one sentence on what it does>. Use when the user says "<trigger 1>", "<trigger 2>", ... (triggers in brain language and English).
---

# <Title>

## When to use
## Inputs
## Steps
## Output
## Guardrails
```

Shared guardrails (add the relevant ones to every workflow):

- G1 Facts vs assumptions: label numbers and claims Fact (source) / Assumption / Missing.
- G2 User decides: give options and a recommendation; do not decide for the user.
- G3 Draft only: anything for outside the folder is a draft in `20-drafts/`; the user reviews and sends.
- G4 Write zone: write only in `00-inbox/`, `10-daily/`, `20-drafts/`, `70-decisions/` unless `CLAUDE.md` says otherwise.
- G5 Sources: prices, policies, and terms come only from `40-sources/`; if missing, ask, do not invent.
- G6 Privacy: no customer phone numbers, ID numbers, bank details, salaries in notes; use "Customer A", "Staff 01".

The decision-brief workflow is not here: it is fixed in `templates/<lang>/decision-brief.SKILL.md` and copied as-is.

---

## Leadership

### weekly-business-review
- Use: weekly look at the business (or team) numbers.
- Inputs: this week's numbers the user pastes or a report in `40-sources/`; last week's review in `10-daily/` if any; quarterly goals from `ABOUT-BUSINESS.md`.
- Steps: 1) list numbers with source; 2) compare with last week and with the goal; 3) pick the 3 biggest gaps; 4) for each gap: what we know, what is missing, one question to ask the team; 5) suggest which gap deserves a decision brief.
- Output: `10-daily/YYYY-Www-weekly-review.md`.
- Guardrails: G1, G2, G4. Do not compute trends from fewer than 2 data points; say "not enough data".

### delegation-brief
- Use: handing a piece of work to someone.
- Inputs: the work, the person (role only), deadline, budget or limits.
- Steps: 1) outcome in one sentence and how it is measured; 2) context the person needs; 3) what they may decide alone, what needs approval; 4) deadline and check-in points; 5) what "done" looks like.
- Output: `20-drafts/delegation-<slug>.md`, ready to send by the user.
- Guardrails: G2, G3. If the outcome cannot be measured, ask before writing.

### cash-and-stock-check
- Use: weekly or monthly check on cash and stock (or materials).
- Inputs: cash balance, expected inflows and outflows for the next weeks, stock report; all from the user or `40-sources/`.
- Steps: 1) simple 8-week cash table (in, out, balance) using only given numbers; 2) mark estimated lines Assumption; 3) list slow-moving stock or materials over a threshold the user sets; 4) list 2 to 3 options (promote, bundle, return to supplier, delay purchase) with trade-offs; 5) note what decision is needed and by when.
- Output: `10-daily/YYYY-MM-DD-cash-stock.md`.
- Guardrails: G1, G2, G6. Not accounting or tax advice; say so when the question is about tax.

### pricing-review
- Use: deciding whether to change prices or discounts.
- Inputs: current prices and costs from `40-sources/`, competitor prices the user found, sales volume.
- Steps: 1) margin per item group; 2) where we stand vs competitors (only from given data); 3) options with effect on margin and volume, volume effect labeled Assumption; 4) hand over to decision-brief if a change is proposed.
- Output: `70-decisions/YYYY-MM-DD-pricing-<slug>.md` as input to a decision brief.
- Guardrails: G1, G2, G5.

### meeting-prep
- Use: before an important meeting.
- Inputs: who (role or organization), goal, history notes, documents.
- Steps: 1) goal and best acceptable outcome; 2) what they likely want (Assumption); 3) 5 questions to ask; 4) what we can and cannot offer; 5) one-page brief.
- Output: `20-drafts/meeting-prep-<slug>.md`.
- Guardrails: G1, G2. No personal information about the other party beyond what the user gives.

### hiring-scorecard
- Use: before opening a job or interviewing.
- Inputs: role, why now, budget range (optional), the team it joins.
- Steps: 1) mission of the role in one sentence; 2) 3 to 5 measurable outcomes for the first 6 months; 3) skills and behaviors linked to those outcomes; 4) interview questions per outcome; 5) scoring scale.
- Output: `20-drafts/scorecard-<role>.md`.
- Guardrails: G2, G6. No questions about age, marital status, religion, or other protected traits.

### weekly-team-plan
- Use: Monday planning for a team.
- Inputs: priorities from the owner, last week's carry-over, staff availability (roles, not personal data), known events.
- Steps: 1) 3 priorities for the week; 2) tasks per priority with owner role and deadline; 3) staffing or shift gaps; 4) risks and what to watch; 5) items that need the owner's approval.
- Output: `10-daily/YYYY-Www-team-plan.md`.
- Guardrails: G2, G4.

### one-on-one-prep
- Use: before a one-on-one with a team member.
- Inputs: previous one-on-one notes, recent work, the manager's concerns.
- Steps: 1) follow-ups from last time; 2) wins to recognize, specific; 3) one or two topics to discuss, with open questions; 4) support the person may need.
- Output: `10-daily/YYYY-MM-DD-1on1-<role-or-initials>.md`.
- Guardrails: G6. Stay with observed facts about work; no diagnosis of personality.

### incident-review
- Use: after something went wrong (late delivery, stock mismatch, customer complaint, outage).
- Inputs: timeline from the user, evidence documents.
- Steps: 1) what happened, in timeline form, facts only; 2) impact; 3) causes, separating confirmed from suspected; 4) 1 to 3 fixes with owner role and date; 5) how to know the fix worked. Blameless: focus on the process, not on a person.
- Output: `70-decisions/YYYY-MM-DD-incident-<slug>.md`.
- Guardrails: G1, G2, G6.

### sop-writer
- Use: writing or updating a standard procedure.
- Inputs: how the work is done today (user describes or a video transcript), current problems.
- Steps: 1) purpose and scope; 2) roles; 3) numbered steps with checks; 4) common mistakes; 5) what to do when something is off.
- Output: `20-drafts/sop-<slug>.md`; becomes official only when the user moves it.
- Guardrails: G3, G4. Mark any step the user did not describe as Assumption.

## Growth

### campaign-brief
- Use: before spending on a campaign.
- Inputs: goal, product or collection, budget, dates, channels, stock available.
- Steps: 1) one measurable goal; 2) audience and the reason to buy now; 3) offer, checked against margin and stock; 4) channels and budget split; 5) success and stop rules; 6) risks.
- Output: `20-drafts/campaign-<slug>.md`.
- Guardrails: G1, G2, G3, G5. Check that the offered stock exists before proposing it.

### content-calendar
- Use: planning content for a month.
- Inputs: campaigns and launches, channels, team capacity, brand guide in `40-sources/`.
- Steps: 1) themes per week; 2) posts per channel with format and owner role; 3) what needs photos, products, or approvals; 4) leave slack for reactive content.
- Output: `20-drafts/content-calendar-YYYY-MM.md`.
- Guardrails: G3. Fit the plan to stated capacity; flag overload.

### campaign-report
- Use: after or during a campaign.
- Inputs: numbers exported from ad platforms, store, or marketplace.
- Steps: 1) table of measured results with source; 2) compare with the brief's goal; 3) what likely worked and why, labeled Assumption; 4) keep / change / stop recommendation; 5) what to test next.
- Output: `20-drafts/campaign-report-<slug>.md`.
- Guardrails: G1, G2. Do not attribute sales to a channel without the tracking data to show it.

### product-page-copy
- Use: writing or improving a product page or listing.
- Inputs: product facts (material, size, care), photos description, brand guide, customer questions.
- Steps: 1) headline and the main benefit; 2) facts table; 3) size or usage guidance; 4) answers to the top customer questions; 5) variants for website and marketplace.
- Output: `20-drafts/product-<sku-or-slug>.md`.
- Guardrails: G3, G5. No claims (material, origin, certification) that the facts do not support.

### competitor-scan
- Use: looking at what competitors do.
- Inputs: competitor names and pages the user gives.
- Steps: 1) what each offers, price range, channels, from visible public pages only; 2) what customers praise or complain about, if reviews are given; 3) gaps and threats for us, labeled Assumption.
- Output: `20-drafts/competitors-YYYY-MM.md`.
- Guardrails: G1. Public information only; no scraping behind logins.

### quote-builder
- Use: preparing a quotation or proposal.
- Inputs: customer need, quantities, dates, price list and terms in `40-sources/`.
- Steps: 1) restate the need; 2) items, quantities, unit prices from the price list; 3) delivery and payment terms from the terms file; 4) list anything that needs owner approval (discount, rush, special terms); 5) a short cover message.
- Output: `20-drafts/quote-<customer-code>-<date>.md`.
- Guardrails: G3, G5, G6. Never invent a price or a delivery date.

### follow-up-message
- Use: writing follow-ups to leads or past customers.
- Inputs: who (code, not phone number), history, purpose of the message.
- Steps: 1) one purpose per message; 2) personal context from history; 3) a clear next step; 4) two variants (short, warmer).
- Output: `20-drafts/followup-<customer-code>.md`.
- Guardrails: G3, G6. The user sends; no mass messaging without approval.

### pipeline-review
- Use: weekly look at open deals.
- Inputs: pipeline export or list the user pastes.
- Steps: 1) deals by stage with value; 2) deals with no movement in 14 days; 3) next step for each top deal; 4) forecast range, labeled Assumption with the method shown.
- Output: `10-daily/YYYY-Www-pipeline.md`.
- Guardrails: G1, G6.

### call-notes
- Use: right after a customer call or visit.
- Inputs: the user's rough notes or transcript.
- Steps: structure into Need, Decision maker, Budget, Timeline, Concerns, Next step with date.
- Output: `00-inbox/call-<customer-code>-<date>.md`.
- Guardrails: G1, G6. Keep the customer's words separate from our interpretation.

### objection-library
- Use: building answers to common objections.
- Inputs: objections heard, what worked before.
- Steps: per objection: what is behind it (Assumption), an honest answer, proof we can show, when to walk away.
- Output: `20-drafts/objections.md`.
- Guardrails: G5. No claims we cannot prove.

## Operations and service

### bug-triage
- Use: sorting bug reports and requests.
- Inputs: reports from staff or customers, screenshots, logs the user provides.
- Steps: 1) restate each issue with steps to reproduce; 2) impact (orders, money, customers affected) and urgency; 3) priority P-urgent / this week / later; 4) likely area, labeled Assumption; 5) what information is missing.
- Output: `10-daily/YYYY-MM-DD-triage.md`.
- Guardrails: G1. Ask for logs instead of guessing causes.

### change-plan
- Use: before changing the website, sales platform, integration, or device setup.
- Inputs: what to change and why, the system, who is affected.
- Steps: 1) change and expected result; 2) pre-checks and backup; 3) step-by-step procedure; 4) how to verify; 5) rollback steps; 6) timing (low-traffic window) and who to inform.
- Output: `20-drafts/change-<slug>.md`; the user approves before any step runs.
- Guardrails: G2, G3. Never run production changes without explicit approval of this plan.

### tool-evaluation
- Use: comparing tools or vendors.
- Inputs: the need, budget, must-haves, candidates.
- Steps: 1) requirements as a checklist; 2) each candidate against it, with source for each claim (vendor page, trial, quote); 3) total cost for 12 months; 4) switching risk; 5) hand over to decision-brief.
- Output: `70-decisions/YYYY-MM-DD-tool-<slug>.md`.
- Guardrails: G1, G2. Vendor claims are labeled as vendor claims.

### data-pull
- Use: preparing a report or data extract for someone.
- Inputs: the question, data source, period.
- Steps: 1) restate the question and the metric definition; 2) method (query or steps); 3) result table; 4) caveats and data quality notes.
- Output: `20-drafts/data-<slug>.md`.
- Guardrails: G1, G6. Aggregate personal data; no customer-level lists in notes.

### runbook
- Use: documenting a recurring technical task.
- Inputs: how it is done now.
- Steps: purpose, prerequisites, steps with expected output, troubleshooting, who to call.
- Output: `20-drafts/runbook-<slug>.md`.
- Guardrails: G4. Never put passwords in a runbook; reference where they are kept.

### reply-draft
- Use: drafting a reply to a customer message.
- Inputs: the customer message (with personal data removed), order facts, policy files in `40-sources/`.
- Steps: 1) what the customer needs; 2) relevant policy section; 3) reply in brand tone; 4) internal note if action is needed by another team.
- Output: shown in chat or saved in `20-drafts/reply-<case-code>.md`.
- Guardrails: G3, G5, G6. If the policy does not cover it: escalate, do not promise.

### return-exchange-case
- Use: a return, exchange, or refund request.
- Inputs: request, order facts, product condition, return policy.
- Steps: 1) check against each policy condition (time window, condition, proof); 2) eligible / not eligible / needs approval; 3) next steps for warehouse or accounting; 4) customer reply draft.
- Output: `20-drafts/case-<case-code>.md`.
- Guardrails: G2, G3, G5. Exceptions to policy go to the manager via escalation-note.

### voice-of-customer
- Use: weekly summary of customer feedback.
- Inputs: tickets, chats, reviews exported for the week (anonymized).
- Steps: 1) count by topic; 2) top 3 issues with example quotes (no personal data); 3) what changed vs last week; 4) suggestions for product, operations, marketing, labeled Assumption.
- Output: `10-daily/YYYY-Www-voc.md`.
- Guardrails: G1, G6.

### faq-update
- Use: keeping FAQ and canned replies current.
- Inputs: recent questions, current FAQ, policy changes.
- Steps: 1) new questions without an answer; 2) outdated answers; 3) proposed new text, each answer linked to its policy source.
- Output: `20-drafts/faq-update-YYYY-MM.md`.
- Guardrails: G3, G5.

### escalation-note
- Use: passing a case to a manager or another team.
- Inputs: case facts, what was tried.
- Steps: one screen: issue, customer impact, what was tried, what is needed, by when, options.
- Output: `20-drafts/escalation-<case-code>.md`.
- Guardrails: G1, G6.
