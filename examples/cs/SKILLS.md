# Danh mục quy trình

Các quy trình nằm trong `.claude/skills/`. Trong Claude Code gõ `/` để xem, hoặc nói câu kích hoạt. Trong Claude Cowork/Desktop nói "làm theo `.claude/skills/<tên>/SKILL.md`".

| Quy trình | Làm gì | Khi nào dùng | Lưu ở |
|---|---|---|---|
| `decision-brief` | Tóm tắt quyết định: vấn đề, dữ kiện, phương án, đánh đổi, khuyến nghị có điều kiện, người dùng chốt | Phải chọn giữa nhiều hướng | `70-decisions/` |
| `reply-draft` | Trả lời khách theo chính sách và giọng thương hiệu | Tin nhắn khách cần trả lời | trong chat hoặc `20-drafts/` |
| `return-exchange-case` | Đối chiếu chính sách từng điều kiện, kết luận, việc cho kho và kế toán | Mỗi yêu cầu đổi trả | `20-drafts/` |
| `voice-of-customer` | Phản hồi theo chủ đề, 3 vấn đề lớn nhất, gợi ý cho các nhóm | Chiều thứ Sáu | `10-daily/` |

Thêm quy trình mới: tạo thư mục `.claude/skills/<ten-quy-trinh>/` với file `SKILL.md` theo cùng khung (Khi nào dùng, Đầu vào, Các bước, Đầu ra, Giới hạn), rồi thêm một dòng vào bảng trên và bảng trong `CLAUDE.md`.
