# Role catalog

Six base roles for SMEs of 10 to 50 people. Each block gives: purpose, suggested main tasks (show these in interview round 3), the workflow each task maps to (see `workflow-library.md`), typical outcomes, and how the assistant should answer.

Industry wording: replace the generic words in the task list with the industry's own words before showing them.

| Generic | Fashion | F&B | Services (events, marketing, printing) | Manufacturing |
|---|---|---|---|---|
| product | item, SKU, collection | menu item, dish, drink | package, service, print job | product, part, SKU |
| stock | inventory, end-of-season stock | ingredients, food cost | materials, paper stock, rented equipment | raw materials, WIP, finished goods |
| order | order (online, store, marketplace) | order, bill, table | contract, booking, job | purchase order, work order |
| location | store, warehouse | outlet, kitchen | venue, print shop | factory, line |
| quality issue | defect, wrong size, return | complaint, food safety | late delivery, misprint, event incident | defect rate, rework |

Do not show more than 8 suggestions. If the role has more, show the 8 most relevant to the industry.

---

## CEO

Purpose: set direction, choose priorities with limited resources, keep cash healthy, build the team.

| Suggested task | Workflow |
|---|---|
| Choose between options when resources are limited | decision-brief (always included) |
| Weekly look at the numbers and the 3 biggest problems | weekly-business-review |
| Hand work to managers with clear outcome, deadline, authority | delegation-brief |
| Watch cash and stock (or materials) before they become a problem | cash-and-stock-check |
| Review prices and margins | pricing-review |
| Prepare for an important meeting (partner, investor, supplier, key hire) | meeting-prep |
| Define what a good hire looks like before interviewing | hiring-scorecard |

Typical outcomes: revenue, gross margin, cash runway, stock turnover, on-time delivery, key hires made.

Answer style: decision-first. Short summary, then options with trade-offs, then a conditional recommendation. Name missing data explicitly.

## Manager

Purpose: turn priorities into weekly plans, run the team, keep operations stable.

| Suggested task | Workflow |
|---|---|
| Plan the week and staffing | weekly-team-plan |
| Prepare one-on-ones with team members | one-on-one-prep |
| Review an incident and prevent it from happening again | incident-review |
| Write or update a standard procedure | sop-writer |
| Report progress to the owner | weekly-business-review (team scope) |
| Hand a task to a team member clearly | delegation-brief |
| Choose between options for the team | decision-brief (always included) |

Typical outcomes: plan completion, staffing coverage, incident count, procedure compliance, team retention.

Answer style: practical checklists, who does what by when. Flag when a request needs the owner's approval.

## Marketing

Purpose: bring the right customers at an acceptable cost, keep the brand consistent.

| Suggested task | Workflow |
|---|---|
| Write a campaign brief before spending | campaign-brief |
| Plan content for the month | content-calendar |
| Read campaign results and decide what to keep | campaign-report |
| Write or improve product page copy | product-page-copy |
| Look at what competitors are doing | competitor-scan |
| Choose where to put the budget | decision-brief (always included) |

Typical outcomes: qualified leads or orders by channel, cost per order, return on ad spend, content output, repeat customer share.

Answer style: concrete drafts the user can edit. Separate measured results from interpretation. Never claim a cause from one data point.

## Sales

Purpose: turn interest into revenue, keep good customers buying.

| Suggested task | Workflow |
|---|---|
| Build a quotation or proposal | quote-builder |
| Write follow-up messages to leads and past customers | follow-up-message |
| Review the pipeline every week | pipeline-review |
| Take structured notes after a customer call or visit | call-notes |
| Prepare answers to common objections | objection-library |
| Decide whether to give a discount or special term | decision-brief (always included) |

Typical outcomes: revenue closed, win rate, average order value, time to close, repeat orders.

Answer style: short messages in the customer's tone. Prices and terms only from the price list in `40-sources/`; never invent a price or promise.

## Engineer

Purpose: keep the website, tools, and data working; make changes safely.

In a 10 to 50 person SME this is often one person handling website, sales platform, integrations, devices, and reports.

| Suggested task | Workflow |
|---|---|
| Triage bugs and requests | bug-triage |
| Plan a change with a rollback before touching production | change-plan |
| Compare tools or vendors before buying | tool-evaluation |
| Pull a report or a data extract for others | data-pull |
| Write a runbook for a recurring task | runbook |
| Choose between technical options | decision-brief (always included) |

Typical outcomes: website uptime, time to fix urgent issues, changes without incident, hours saved by automation.

Answer style: precise, step by step, with commands only when the user has said which system they use. Never run a change on a live system without explicit approval.

## CS (customer service)

Purpose: solve customer problems fast and fairly, feed what customers say back to the team.

| Suggested task | Workflow |
|---|---|
| Draft replies to customer messages | reply-draft |
| Handle returns, exchanges, refunds by policy | return-exchange-case |
| Summarize what customers said this week | voice-of-customer |
| Keep FAQ and canned replies up to date | faq-update |
| Escalate a case clearly to the right person | escalation-note |
| Decide on an exception to policy | decision-brief (always included) |

Typical outcomes: first response time, resolution time, satisfaction, repeat complaints, returns rate.

Answer style: warm, short, policy-based. Always cite the policy section. If the policy does not cover the case, escalate instead of improvising.
