# Hướng dẫn thiết lập chi tiết

Tài liệu này dành cho người mới, đi từ chưa cài gì tới có brain đầu tiên. Nếu bạn đã quen Claude, `README.md` là đủ.

## 1. Cài nhanh

Đây là cách phù hợp nhất nếu bạn chỉ muốn bắt đầu, không cần biết git hay cách tạo file ZIP.

macOS/Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/samnguyen80/second-brain-generator/main/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/samnguyen80/second-brain-generator/main/install.ps1 | iex
```

Windows cmd:

```cmd
powershell -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/samnguyen80/second-brain-generator/main/install.ps1 | iex"
```

Lệnh tạo `~/second-brain-generator` (Windows: `%USERPROFILE%\second-brain-generator`), nơi có brain mẫu, tài liệu, file ZIP để tải lên Claude và bộ file cho ChatGPT Project. Nó cài skill vào `~/.claude/skills/` cho Claude Code và `~/.agents/skills/` cho Codex; không cần quyền admin, không sửa PATH. Chạy lại an toàn: bản skill cũ được đổi tên `.bak-<thời gian>`.

## 2. Chọn công cụ

| Công cụ | Hợp với ai | Ưu điểm | Lưu ý |
|---|---|---|---|
| Claude Cowork hoặc Claude Desktop | Người không quen dòng lệnh | Cài như ứng dụng thường, giao diện trò chuyện | Không có lớp chặn tự động; trợ lý tự giữ luật trong `CLAUDE.md` |
| Claude Code | Người quen Terminal, hoặc có nhân viên kỹ thuật hỗ trợ | Quy trình tự kích hoạt; file `.claude/settings.json` cho phép ghi trong vùng cho phép, ghi chỗ khác phải hỏi | Cần cài thêm và đăng nhập |
| Codex CLI hoặc app | Người dùng Codex để làm việc với thư mục | Đọc `AGENTS.md`, dùng skill trong `~/.agents/skills/` | Không dùng `.claude/settings.json` làm quyền tự động |
| ChatGPT Desktop | Người quen giao diện ChatGPT | Project giữ file nguồn và instructions cùng cuộc trò chuyện | Không có local Skills và không tự đọc/ghi thư mục máy |

Cả bốn đều cần tài khoản tương ứng. Xem giới hạn, vị trí skill chuẩn và nguồn chính thức trong `ho-tro-ung-dung.md`.

Một brain mở được bằng cả hai công cụ, vì brain chỉ là một thư mục file văn bản.

## 3. Cài đặt ứng dụng

### Claude Cowork hoặc Claude Desktop

1. Tải ứng dụng Claude cho máy tính từ trang chính thức của Anthropic, cài và đăng nhập.
2. Tìm chế độ làm việc với thư mục (Cowork). Lần đầu, ứng dụng sẽ xin quyền đọc, ghi thư mục bạn chọn.

### Claude Code

1. Cài Claude Code theo hướng dẫn chính thức của Anthropic.
2. Mở Terminal, chạy `claude`, đăng nhập theo hướng dẫn trên màn hình.

## 4. Cài skill tạo brain thủ công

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

### Codex

Chép thư mục `skills/second-brain-generator` vào `~/.agents/skills/second-brain-generator`. Khi brain được tạo, mở Terminal ở brain và chạy `codex`; Codex đọc `AGENTS.md`.

### ChatGPT Desktop

1. Tạo Project mới.
2. Vào Project settings và dán nội dung `chatgpt-project-instructions.md` vào Instructions.
3. Với gói Free, ngày đầu tải `CLAUDE.md` (hoặc `AGENTS.md`), `ABOUT-ME.md`, `ABOUT-BUSINESS.md`; ngày sau tải `ROLE-GUIDE.md`, `SKILLS.md`. Free có 5 slot Project nhưng chỉ 3 lượt tải/ngày; Instructions đã dán không chiếm slot. Gói cao hơn có thể thêm tài liệu được phép trong `40-sources/`.
4. ChatGPT sẽ soạn nội dung/file đính kèm trong cuộc trò chuyện; bạn tự lưu vào thư mục brain trên máy.

## 5. Tạo brain đầu tiên

1. Chuẩn bị trước (5 phút): tên doanh nghiệp, ngành, website, vị trí của bạn, 3 đến 5 việc chính bạn muốn trợ lý giúp, và một quyết định bạn đang phân vân.
2. Chuẩn bị tài liệu được phép dùng, nếu có: bảng giá, chính sách đổi trả, quy trình, báo cáo tháng gần nhất. Xoá trước mật khẩu, số tài khoản, lương, thông tin cá nhân của khách.
3. Gõ `Tạo second brain cho tôi.` và trả lời các câu hỏi. Câu nào chưa biết thì nói "bỏ qua"; brain sẽ ghi là "Còn thiếu".
4. Đọc bản tóm tắt Claude đưa ra trước khi tạo thư mục. Sửa chỗ sai, rồi đồng ý.
5. Mở thư mục brain vừa tạo, đọc `SETUP.md` bên trong.

## 6. Tuần đầu dùng brain

| Ngày | Việc |
|---|---|
| Ngày 1 | Điền phần "Còn thiếu" trong `ABOUT-ME.md` và `ABOUT-BUSINESS.md`. Chạy decision brief cho một quyết định thật. |
| Ngày 2–4 | Dùng mỗi ngày một quy trình của vai trò với việc thật. Ghi lại chỗ trợ lý hỏi thừa hoặc thiếu. |
| Ngày 5 | Sửa `ROLE-GUIDE.md`, `CLAUDE.md` và `AGENTS.md` theo điều đã học. Hai file luật phải giống nhau; chạy `python3 scripts/check-parity` trong repo để kiểm các mẫu. |
| Sau 1 tuần | Quyết định có mở rộng vùng ghi hay tạo brain cho nhân viên không. |

## 7. Khi có vấn đề

| Hiện tượng | Cách xử lý |
|---|---|
| Claude không làm theo luật của brain | Đầu phiên gõ: `Đọc CLAUDE.md, ABOUT-ME.md, ABOUT-BUSINESS.md rồi làm theo luật trong đó.` |
| Codex không làm theo luật của brain | Đầu phiên gõ: `Đọc AGENTS.md, ABOUT-ME.md, ABOUT-BUSINESS.md rồi làm theo luật trong đó.` |
| ChatGPT không nhớ bối cảnh | Kiểm tra chat đang nằm trong đúng Project, Instructions đã được dán, và các file nguồn đã được tải lên. |
| Quy trình không tự chạy | Gọi thẳng: `Làm theo .claude/skills/<tên>/SKILL.md cho việc này: ...` |
| Claude điền số liệu không có nguồn | Nhắc: `Số này nguồn ở đâu? Không có nguồn thì ghi là Giả định.` và báo lại trong `CLAUDE.md` nếu lặp lại |
| Claude xin ghi file ngoài vùng cho phép | Đọc kỹ nội dung thay đổi; chỉ đồng ý khi đúng ý bạn |
| Không thấy thư mục `.claude` | Thư mục bắt đầu bằng dấu chấm bị ẩn. Trên Mac: Cmd + Shift + . trong Finder. Trên Windows: bật hiện mục ẩn trong File Explorer |
