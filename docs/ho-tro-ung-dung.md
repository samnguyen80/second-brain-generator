# Hỗ trợ ứng dụng

Đã đối chiếu tài liệu chính thức ngày 2026-12-04. Đường dẫn và giao diện có thể thay đổi theo phiên bản ứng dụng.

| Ứng dụng | Nạp luật/skill từ đâu | Cách cài hoặc dùng | Giới hạn |
|---|---|---|---|
| Claude Code | User skill ở `~/.claude/skills/second-brain-generator/SKILL.md`; brain đọc `CLAUDE.md` | Installer chép skill vào đúng vị trí. Mở terminal ở thư mục brain, chạy `claude`, rồi gõ yêu cầu. | `.claude/settings.json` chỉ có hiệu lực với Claude Code; không dùng làm cơ chế bảo vệ ở ứng dụng khác. |
| Claude Desktop và Cowork | Skills trong tài khoản Claude; Cowork làm việc với thư mục được chọn | Tải `second-brain-generator-skill.zip` qua Customize > Skills > Create skill > Upload a skill. Trong Cowork, mở thư mục brain để Claude đọc các file. | Tính năng Skills cần được bật; tên mục có thể là Customize/Skills hoặc Capabilities theo phiên bản và tổ chức. |
| Codex CLI và app | Chuẩn hiện hành cho user skill là `~/.agents/skills/second-brain-generator/SKILL.md`; brain đọc `AGENTS.md` | Installer chép vào `~/.agents/skills/`. Mở terminal tại brain, chạy `codex`. | `~/.codex/skills` có thể tồn tại từ bản cũ/cấu hình riêng nhưng không phải vị trí chuẩn được tài liệu OpenAI hiện hành nêu; installer không ghi kép để tránh hai bản lệch nhau. |
| ChatGPT Desktop | Không có luồng cài local Skill tương đương cho người dùng trong tài liệu ChatGPT; dùng Project: instructions + 5 file brain | Tạo Project, vào Project settings, dán `chatgpt-project-instructions.md`; Free tải 3 file/ngày: ngày đầu `CLAUDE.md` (hoặc `AGENTS.md`), `ABOUT-ME.md`, `ABOUT-BUSINESS.md`; ngày sau `ROLE-GUIDE.md`, `SKILLS.md`. | Project không tự đọc/ghi thư mục máy. File/project: Free 5, Go/Plus 25, Edu/Pro/Business/Enterprise 40. Free tải tối đa 3 file/ngày. Project Instructions được dán nên không chiếm slot file; không có giới hạn ký tự Project instructions được công bố. |

Nguồn chính thức:

- Claude Skills: https://support.claude.com/en/articles/12512180-use-skills-in-claude
- Claude Code cài đặt: https://support.claude.com/en/articles/14554922-claude-code-user-faq
- OpenAI CLI skill paths: https://developers.openai.com/api/reference/cli
- Codex và `AGENTS.md`: https://developers.openai.com/cookbook/examples/gpt-5/codex_prompting_guide
- ChatGPT Projects: https://help.openai.com/en/articles/10169521-projects-in-chatgpt
- ChatGPT Custom Instructions: https://help.openai.com/en/articles/8096356-chatgpt-custom-instructions
