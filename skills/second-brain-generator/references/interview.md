# Interview script

Ask in rounds. Max 4 questions per message. Use structured questions when the tool supports them (max 4 options each; an "Other" free-text option is always allowed). Talk to the user in the language they use with you; the wording below is given in English and Vietnamese.

Record every answer with its source. Anything skipped becomes Missing. Do not ask the same question twice; if the user skips, move on.

## Round 0 - Owner and language

| # | English | Tiếng Việt | Options |
|---|---|---|---|
| 0.1 | Is this brain for you or for someone on your team? | Brain này tạo cho anh/chị hay cho một người trong đội? | For me / For a team member |
| 0.2 | Which language should the brain be written in? | Brain viết bằng ngôn ngữ nào? | Vietnamese / English |

Note for 0.2: explain in one line that this only sets the language of the generated files; the setup guide stays Vietnamese.

## Round 1 - Business (input groups 1 to 3)

| # | English | Tiếng Việt | Type |
|---|---|---|---|
| 1.1 | What is the business name? | Tên doanh nghiệp là gì? | free text |
| 1.2 | Which industry is closest? | Ngành hàng gần nhất là gì? | Fashion and apparel / Food and beverage / Services: events, marketing, printing / Manufacturing (Other: describe) |
| 1.3 | Website or main sales page? "None" is fine. | Website hoặc trang bán hàng chính? Chưa có cũng được. | free text |

After 1.3: if you can browse, read only the home, about, and contact pages. Summarize what you found in 3 to 6 bullets labeled `Fact (website, <date>)` and show them to the user: "Is this correct?" Corrections from the user override the website and are labeled `Fact (user said)`.

## Round 2 - Position (input group 4)

| # | English | Tiếng Việt | Options |
|---|---|---|---|
| 2.1 | Which position is closest to the brain owner? | Vị trí của người dùng brain gần nhất với vai trò nào? | Two-step: first "Leadership" (CEO, Manager) / "Growth" (Marketing, Sales) / "Operations and service" (Engineer, CS); then the exact role |
| 2.2 | Actual job title, if different | Chức danh thực tế, nếu khác | free text, optional |

Map titles to base roles:

| Title examples | Base role |
|---|---|
| Owner, founder, director, general manager | CEO |
| Store manager, operations manager, kitchen manager, production supervisor, team lead | Manager |
| Marketing, content, ads, social, livestream, brand | Marketing |
| Sales, account executive, B2B sales, telesales, online sales | Sales |
| IT, developer, technical staff, website admin, data, systems | Engineer |
| Customer service, customer care, hotline, after-sales | CS |

## Round 3 - Main tasks (input group 5)

Show the suggestion list for the base role from `role-catalog.md`, using the industry wording. Ask the user to pick 3 to 5. Multi-select. Allow free-text additions.

- If more than 5 are picked, ask which 5 matter most this quarter; keep the rest in `ROLE-GUIDE.md` under "Later".
- A free-text task that matches no workflow: map it to the closest workflow and tell the user; if none is close, create a minimal workflow with the generic skeleton (When to use, Inputs, Steps, Output, Guardrails) and mark the steps `Assumption - confirm with user`.

Decision brief is always included and does not count toward the 3 to 5.

## Round 4 - Context (optional, all skippable)

Ask in one message, tell the user they can skip any:

| # | English | Tiếng Việt |
|---|---|---|
| 4.1 | Team size and how it is split (roughly) | Quy mô đội ngũ, chia thế nào (ước chừng) |
| 4.2 | Sales channels or where customers come from | Kênh bán hoặc khách đến từ đâu |
| 4.3 | Top 3 goals for this quarter | 3 mục tiêu lớn nhất quý này |
| 4.4 | One decision you are facing now | Một quyết định đang cần chốt lúc này |
| 4.5 | How should the assistant talk to you (form of address, short or detailed) | Trợ lý nên xưng hô và trả lời thế nào (ngắn hay chi tiết) |

For 4.1 and 4.2, numbers the user gives as estimates are labeled `Assumption (user estimate)`.
For 4.4, store it in `00-inbox/first-decision.md` (or the VI equivalent name `00-inbox/quyet-dinh-dau-tien.md`) so the user can run the decision brief on it first.

## Round 5 - Permitted documents

| # | English | Tiếng Việt |
|---|---|---|
| 5.1 | Which documents may this brain use? (price list, policy, brand guide, org chart, recent report) | Brain được phép dùng tài liệu nào? (bảng giá, chính sách, bộ nhận diện, sơ đồ tổ chức, báo cáo gần đây) |
| 5.2 | Confirm: you are allowed to share these, and they have no passwords, ID numbers, bank details, or salaries | Xác nhận: anh/chị được phép chia sẻ, và tài liệu không có mật khẩu, số căn cước, số tài khoản, lương |

If the user is in a chat app without file access, ask them to paste the relevant text and save it as a markdown file in `40-sources/`.

## Confirmation message

Before writing, show:

```
Business: <name> - <industry> - <website or "none">
Known facts: <n> (sources: user, website, documents)
Owner: <name or role> - <base role> - <title>
Tasks -> workflows: <task> -> <workflow>, ...
Always included: decision-brief
Missing (left blank): <list>
Language: <LANG>   Folder: <path>
Write zones at start: 00-inbox, 10-daily, 20-drafts, 70-decisions
Proceed?
```
