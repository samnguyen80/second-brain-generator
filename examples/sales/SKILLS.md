# Danh mục quy trình

Các quy trình nằm trong `.claude/skills/`. Trong Claude Code gõ `/` để xem, hoặc nói câu kích hoạt. Trong Claude Cowork/Desktop nói "làm theo `.claude/skills/<tên>/SKILL.md`".

| Quy trình | Làm gì | Khi nào dùng | Lưu ở |
|---|---|---|---|
| `decision-brief` | Tóm tắt quyết định: vấn đề, dữ kiện, phương án, đánh đổi, khuyến nghị có điều kiện, người dùng chốt | Phải chọn giữa nhiều hướng | `70-decisions/` |
| `quote-builder` | Báo giá từ bảng giá, đánh dấu việc cần CEO duyệt, tin nhắn gửi kèm | Khách doanh nghiệp hỏi giá | `20-drafts/` |
| `follow-up-message` | Tin nhắn chăm lại khách, hai phiên bản | Khách chưa trả lời, tới mùa đặt mới | trong chat hoặc `20-drafts/` |
| `pipeline-review` | Cơ hội theo giai đoạn, cơ hội đứng yên, dự báo có cách tính | Sáng thứ Hai | `10-daily/` |

Thêm quy trình mới: tạo thư mục `.claude/skills/<ten-quy-trinh>/` với file `SKILL.md` theo cùng khung (Khi nào dùng, Đầu vào, Các bước, Đầu ra, Giới hạn), rồi thêm một dòng vào bảng trên và bảng trong `CLAUDE.md`.
