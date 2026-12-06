---
type: guide
---

# Thiết lập brain

Thư mục này là bộ não thứ hai của bạn: một nhóm file văn bản giúp trợ lý AI hiểu doanh nghiệp, vai trò và cách bạn làm việc. Mở cùng một thư mục bằng công cụ nào cũng được.

| Công cụ | Dùng để | Cần cài |
|---|---|---|
| Claude Cowork hoặc Claude Desktop | Trò chuyện và nhờ Claude làm việc trên thư mục, dễ bắt đầu nhất | Ứng dụng Claude trên máy tính |
| Claude Code | Như trên, thêm quy trình tự kích hoạt và chặn ghi ngoài vùng cho phép | Claude Code (dòng lệnh) |
| Codex CLI hoặc app | Làm việc với cùng brain, đọc `AGENTS.md` | Codex |
| ChatGPT Desktop | Giữ bối cảnh bằng Project và các file đã tải lên | ChatGPT Desktop |
| Obsidian (không bắt buộc) | Tự đọc, sửa, tìm note | Obsidian |

## Bước 1. Đặt thư mục và điền thông tin (10 phút)

1. Đặt thư mục brain ở chỗ cố định trên máy, ví dụ trong Tài liệu.
2. Mở `ABOUT-ME.md`, điền các mục còn trống: tên gọi, xưng hô, ba việc đang tập trung.
3. Mở `ABOUT-BUSINESS.md`, xem các dòng ghi "Còn thiếu" hoặc "Giả định". Điền hoặc sửa những gì bạn biết chắc, đổi nhãn thành "Dữ kiện (người dùng nói)".
4. Đọc lướt `CLAUDE.md` và `AGENTS.md` để biết trợ lý làm việc theo luật nào. Hai file phải giống hệt nhau.

## Bước 2a. Mở bằng Claude Cowork hoặc Claude Desktop

1. Mở ứng dụng Claude, chọn chế độ làm việc với thư mục (Cowork), chọn thư mục brain này và cho phép đọc, ghi.
2. Câu đầu tiên mỗi phiên:

   ```
   Đọc CLAUDE.md, ABOUT-ME.md, ABOUT-BUSINESS.md rồi làm theo luật trong đó.
   ```

   Nếu ứng dụng có mục chỉ dẫn cho dự án hoặc thư mục, dán câu trên vào đó để khỏi gõ lại. Tên mục tuỳ phiên bản ứng dụng.
3. Quy trình không tự chạy thì gọi thẳng: "Làm theo `.claude/skills/decision-brief/SKILL.md` cho vấn đề này: ..."

Lưu ý: trong Cowork/Desktop không có lớp chặn tự động. Trợ lý vẫn theo luật trong `CLAUDE.md`, nhưng khi trợ lý xin ghi file ngoài vùng cho phép, xoá file hoặc gửi dữ liệu ra ngoài, bạn đọc kỹ trước khi đồng ý.

## Bước 2b. Mở bằng Claude Code

1. Cài Claude Code theo hướng dẫn chính thức của Anthropic và đăng nhập.
2. Mở Terminal:

   ```bash
   cd duong-dan/toi/thu-muc-brain
   claude
   ```

3. Claude Code tự đọc `CLAUDE.md` và nạp quy trình trong `.claude/skills/`. Gõ `/` để xem danh sách, hoặc nói bằng tiếng Việt như bảng trong `CLAUDE.md`.
4. File `.claude/settings.json` cho phép trợ lý ghi trong `00-inbox/`, `10-daily/`, `20-drafts/`, `70-decisions/` mà không hỏi; ghi chỗ khác sẽ hỏi bạn trước.

## Bước 2c. Mở bằng Codex

1. Mở Terminal trong thư mục brain rồi chạy `codex`.
2. Câu đầu tiên nếu cần: `Đọc AGENTS.md, ABOUT-ME.md, ABOUT-BUSINESS.md rồi làm theo luật trong đó.`
3. Codex dùng các quy trình trong `.agents/skills/`. File `AGENTS.md` giống hệt `CLAUDE.md` để hai ứng dụng có cùng luật. Quyền đọc/ghi do Codex hỏi hoặc cấu hình riêng, không do file này cấp.

## Bước 2d. Mở bằng ChatGPT Desktop

1. Tạo Project mới, vào Project settings và làm theo `CHATGPT-PROJECT.md`.
2. Với gói Free, ngày đầu tải `CLAUDE.md` (hoặc `AGENTS.md`), `ABOUT-ME.md`, `ABOUT-BUSINESS.md`; ngày sau tải `ROLE-GUIDE.md`, `SKILLS.md`. Free có 5 slot nhưng chỉ 3 lượt tải/ngày; Instructions đã dán không chiếm slot. Gói cao hơn mới thêm tài liệu cần dùng.
3. ChatGPT không tự mở hoặc sửa thư mục brain trên máy. Khi cần tạo/sửa note, yêu cầu ChatGPT trả nội dung và đường dẫn, sau đó bạn lưu vào đúng thư mục.

## Bước 3. Thử với một việc thật

Chọn một quyết định bạn đang phân vân, rồi nói:

```
Lập decision brief cho câu hỏi: <câu hỏi của bạn>
```

Trợ lý sẽ hỏi phần còn thiếu trước, sau đó lập bản tóm tắt sáu phần trong `70-decisions/`. Bạn đọc, chọn phương án, và nói cho trợ lý biết bạn chốt gì.

## Thêm tài liệu

Chép tài liệu bạn được phép dùng vào `40-sources/` (bảng giá, chính sách đổi trả, quy trình, báo cáo). Thêm một dòng vào `40-sources/README.md`: tên, nội dung, ngày, ai cung cấp. Không chép file có mật khẩu, số tài khoản, lương, hay thông tin cá nhân của khách.

## Mở rộng vùng ghi

Khi đã quen, bạn có thể cho trợ lý ghi thêm thư mục khác: sửa mục "Ban đầu chỉ ghi trong vùng cho phép" trong `CLAUDE.md`, và nếu dùng Claude Code thì thêm dòng tương ứng vào `.claude/settings.json`, ví dụ `"Edit(./30-projects/**)"`.

## Sao lưu (không bắt buộc)

- Cách đơn giản: sao chép thư mục sang ổ khác định kỳ.
- Dùng git: `git init` rồi commit tại máy. Nếu muốn đẩy lên mạng, chỉ dùng kho riêng tư (private), vì brain có ghi chú công việc và quyết định.
- Không bật đồng bộ đám mây công khai cho thư mục này.
