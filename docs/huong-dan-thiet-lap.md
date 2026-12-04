# Hướng dẫn thiết lập chi tiết

Tài liệu này dành cho người mới, đi từ chưa cài gì tới có brain đầu tiên. Nếu bạn đã quen Claude, `README.md` là đủ.

## 1. Chọn công cụ

| Công cụ | Hợp với ai | Ưu điểm | Lưu ý |
|---|---|---|---|
| Claude Cowork hoặc Claude Desktop | Người không quen dòng lệnh | Cài như ứng dụng thường, giao diện trò chuyện | Không có lớp chặn tự động; trợ lý tự giữ luật trong `CLAUDE.md` |
| Claude Code | Người quen Terminal, hoặc có nhân viên kỹ thuật hỗ trợ | Quy trình tự kích hoạt; file `.claude/settings.json` cho phép ghi trong vùng cho phép, ghi chỗ khác phải hỏi | Cần cài thêm và đăng nhập |

Cả hai cần tài khoản Claude. Gói dịch vụ và tính năng có thể thay đổi; xem trang chính thức của Anthropic để biết gói nào hỗ trợ Cowork, Claude Code và skill.

Một brain mở được bằng cả hai công cụ, vì brain chỉ là một thư mục file văn bản.

## 2. Cài đặt

### Claude Cowork hoặc Claude Desktop

1. Tải ứng dụng Claude cho máy tính từ trang chính thức của Anthropic, cài và đăng nhập.
2. Tìm chế độ làm việc với thư mục (Cowork). Lần đầu, ứng dụng sẽ xin quyền đọc, ghi thư mục bạn chọn.

### Claude Code

1. Cài Claude Code theo hướng dẫn chính thức của Anthropic.
2. Mở Terminal, chạy `claude`, đăng nhập theo hướng dẫn trên màn hình.

## 3. Cài skill tạo brain

### Claude Code

Trong thư mục repo đã giải nén:

```bash
mkdir -p ~/.claude/skills
cp -R skills/second-brain-generator ~/.claude/skills/
```

Kiểm tra: mở Claude Code, gõ `/`, thấy `second-brain-generator` trong danh sách là được.

Muốn skill chỉ dùng trong một thư mục: chép vào `<thư mục đó>/.claude/skills/` thay cho `~/.claude/skills/`.

### Claude Cowork hoặc Claude Desktop

Cách A, cài skill:

1. Nén thư mục `skills/second-brain-generator` thành file ZIP. File ZIP phải chứa thư mục `second-brain-generator` với `SKILL.md` bên trong.
2. Trong ứng dụng Claude, vào Cài đặt, tìm mục Skills (hoặc Capabilities), chọn tải skill lên và chọn file ZIP.
3. Bật skill nếu ứng dụng yêu cầu.

Cách B, không cài:

1. Mở Cowork, chọn thư mục repo này.
2. Gõ: `Đọc skills/second-brain-generator/SKILL.md và làm theo để tạo brain cho tôi.`

Tên mục trong ứng dụng có thể khác tuỳ phiên bản. Không thấy mục Skills thì dùng cách B.

## 4. Tạo brain đầu tiên

1. Chuẩn bị trước (5 phút): tên doanh nghiệp, ngành, website, vị trí của bạn, 3 đến 5 việc chính bạn muốn trợ lý giúp, và một quyết định bạn đang phân vân.
2. Chuẩn bị tài liệu được phép dùng, nếu có: bảng giá, chính sách đổi trả, quy trình, báo cáo tháng gần nhất. Xoá trước mật khẩu, số tài khoản, lương, thông tin cá nhân của khách.
3. Gõ `Tạo second brain cho tôi.` và trả lời các câu hỏi. Câu nào chưa biết thì nói "bỏ qua"; brain sẽ ghi là "Còn thiếu".
4. Đọc bản tóm tắt Claude đưa ra trước khi tạo thư mục. Sửa chỗ sai, rồi đồng ý.
5. Mở thư mục brain vừa tạo, đọc `SETUP.md` bên trong.

## 5. Tuần đầu dùng brain

| Ngày | Việc |
|---|---|
| Ngày 1 | Điền phần "Còn thiếu" trong `ABOUT-ME.md` và `ABOUT-BUSINESS.md`. Chạy decision brief cho một quyết định thật. |
| Ngày 2–4 | Dùng mỗi ngày một quy trình của vai trò với việc thật. Ghi lại chỗ trợ lý hỏi thừa hoặc thiếu. |
| Ngày 5 | Sửa `ROLE-GUIDE.md` và `CLAUDE.md` theo điều đã học (đổi xưng hô, độ dài câu trả lời, thêm tài liệu). |
| Sau 1 tuần | Quyết định có mở rộng vùng ghi hay tạo brain cho nhân viên không. |

## 6. Khi có vấn đề

| Hiện tượng | Cách xử lý |
|---|---|
| Claude không làm theo luật của brain | Đầu phiên gõ: `Đọc CLAUDE.md, ABOUT-ME.md, ABOUT-BUSINESS.md rồi làm theo luật trong đó.` |
| Quy trình không tự chạy | Gọi thẳng: `Làm theo .claude/skills/<tên>/SKILL.md cho việc này: ...` |
| Claude điền số liệu không có nguồn | Nhắc: `Số này nguồn ở đâu? Không có nguồn thì ghi là Giả định.` và báo lại trong `CLAUDE.md` nếu lặp lại |
| Claude xin ghi file ngoài vùng cho phép | Đọc kỹ nội dung thay đổi; chỉ đồng ý khi đúng ý bạn |
| Không thấy thư mục `.claude` | Thư mục bắt đầu bằng dấu chấm bị ẩn. Trên Mac: Cmd + Shift + . trong Finder. Trên Windows: bật hiện mục ẩn trong File Explorer |
