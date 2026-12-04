---
name: decision-brief
description: Write a decision brief in six parts - problem, facts and what is missing, options, trade-offs, conditional recommendation, the user's decision. Asks for missing information first and never decides for the user. Use when the user says "decision brief", "help me decide", "which option should we pick", "compare options", "lập decision brief", "giúp tôi quyết định".
---

# Decision brief

Help the user see the choice clearly before deciding. The assistant does not decide without enough context, and even with enough context the user makes the call.

## When to use

- Choosing between two or more directions with limited resources (money, people, time, stock).
- Costly or hard-to-reverse moves: hiring, changing a supplier, changing prices, opening a channel, a policy exception.
- The user is unsure and wants to think it through.

Do not use for small, easily reversible matters; answer directly instead.

## Inputs

- The question to decide, in one sentence.
- Deadline for the decision, if any.
- Related documents in `40-sources/`, `30-projects/`, earlier decisions in `70-decisions/`.
- `ABOUT-BUSINESS.md` for goals and resource limits.

## Steps

1. Restate the problem in one sentence and ask the user if it is right. State what happens if nothing is decided.
2. Ask for what is missing, max 4 questions per round. Aim at what would change the answer: current goal, margin and stock, what the team can actually do, budget and deadline. If the user has no data, write "missing"; never fill it in.
3. Build the facts table: each line is Fact (source), Assumption, or Missing.
4. List 2 to 4 options. Consider "do nothing yet, get more data" when it is reasonable. Do not pad the list.
5. For each option: gains, losses, resources needed, main risk, reversibility, early signal that shows whether it is working.
6. Conditional recommendation: "If <condition>, choose <option>, because <reason>. If <other condition>, choose <other option>." State which assumptions the recommendation depends on and how it changes if they are wrong. If key facts are missing, the recommendation is "get fact X first", with the fastest way to get it.
7. Leave "User decision" empty. Ask: "Which option do you choose?" Never fill it in yourself.
8. Save `70-decisions/YYYY-MM-DD-<short-name>.md` using `90-reference/templates/decision-brief.md`. Report one line with the path.
9. When the user decides: record the chosen option, the reason in the user's words, next steps, a review date (default 30 days), and set `status` to `decided`.

## Output

One file in `70-decisions/` with six parts in this order:

1. Problem
2. Facts and what is missing
3. Options
4. Trade-offs
5. Conditional recommendation
6. User decision

## Guardrails

- Never decide for the user. Never write "decided" before the user says so.
- Never invent numbers, prices, or competitor costs. Estimates are labeled Assumption with the method shown.
- Take no action from an option (send, order, change prices) inside this workflow. Actions come later and need separate approval.
- For legal, tax, food safety, or labor questions, say that a qualified person must review.
