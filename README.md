# Second Brain Generator

Bộ công cụ giúp chủ doanh nghiệp nhỏ và vừa tạo "bộ não thứ hai" (second brain) cho chính mình và cho nhân viên: một thư mục giúp trợ lý AI (Claude) hiểu doanh nghiệp, hiểu vai trò của người dùng, và làm việc theo quy trình với giới hạn rõ ràng.

Dùng được với Claude Desktop/Cowork, Claude Code, Codex (CLI và app) và ChatGPT Desktop.

## Cài nhanh bằng một dòng lệnh

Lệnh dưới đây tải bản phát hành từ GitHub, cài skill cho Claude Code và Codex, rồi tạo thư mục `second-brain-generator` trong thư mục người dùng với brain mẫu, tài liệu, ZIP cho Claude và bộ Project cho ChatGPT. Không cần git, quyền admin hay sửa PATH.

macOS hoặc Linux:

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

Gỡ gọn bản cài do lệnh tạo ra: chạy lại lệnh với `SBG_UNINSTALL=1` (PowerShell: `$env:SBG_UNINSTALL=1; ...`). Bản backup skill `.bak-...` không bị xoá.

| Ứng dụng | Sau khi cài |
|---|---|
| Claude Code | Mở Terminal tại nơi muốn đặt brain, chạy `claude`, gõ `Tạo second brain cho tôi.` |
| Claude Desktop/Cowork | Vào Customize > Skills, tải `~/second-brain-generator/second-brain-generator-skill.zip`; Cowork mở trực tiếp thư mục brain. |
| Codex CLI/app | Mở Terminal tại nơi muốn đặt brain, chạy `codex`, gõ `Tạo second brain cho tôi.` Codex đọc `AGENTS.md`. |
| ChatGPT Desktop | Tạo Project, dán `chatgpt-project-instructions.md` vào Project settings, rồi tải 5 file brain thiết yếu. Gói Free có 5 slot nhưng chỉ tải 3 file/ngày, nên làm trong 2 ngày. |

Chi tiết và giới hạn từng ứng dụng: `docs/ho-tro-ung-dung.md`.

## Trong repo có gì

| Thư mục | Nội dung |
|---|---|
| `skills/second-brain-generator/` | Skill tạo brain. Phỏng vấn bạn 5 nhóm thông tin, rồi sinh ra thư mục brain dùng được ngay. |
| `examples/` | 6 brain mẫu cho một shop thời trang hư cấu 25 người ở TP.HCM: CEO, Manager, Marketing, Sales, Engineer, CS. |
| `docs/` | Hướng dẫn thiết lập chi tiết và cách tạo brain cho nhân viên. |

Skill và chỉ dẫn vận hành skill viết bằng tiếng Anh (để Claude làm theo chính xác). Hướng dẫn cho người dùng viết bằng tiếng Việt. Brain sinh ra viết bằng tiếng Việt hoặc tiếng Anh, tuỳ bạn chọn.

## Brain khác một cuộc chat ở đâu

Khi công việc nằm rải rác ở nhiều cuộc chat, bạn phải nhắc lại mục tiêu và quyết định cũ mỗi lần. Brain giữ sẵn ba thứ để trợ lý dùng lại:

- Bối cảnh: doanh nghiệp làm gì, bạn phụ trách gì, mục tiêu và nguồn lực ra sao.
- Cách làm: hỏi phần còn thiếu, dùng tài liệu bạn cho phép, so sánh phương án, nêu đánh đổi.
- Giới hạn: phân biệt dữ kiện với giả định; bạn giữ quyền chốt quyết định và duyệt hành động; ban đầu trợ lý chỉ ghi trong vùng bạn cho phép.

Mọi brain tạo từ skill này đều giữ bốn nguyên tắc:

1. Mỗi con số, mỗi nhận định ghi rõ là Dữ kiện (kèm nguồn), Giả định, hay Còn thiếu. Không có dữ liệu thì để trống, không bịa.
2. Trợ lý đưa phương án và khuyến nghị; bạn chốt. Tin nhắn, báo giá, bài đăng chỉ là bản nháp cho tới khi bạn duyệt và tự gửi.
3. Ban đầu trợ lý chỉ được ghi vào 4 thư mục: `00-inbox/`, `10-daily/`, `20-drafts/`, `70-decisions/`. Muốn mở rộng, bạn tự sửa.
4. Chỉ dùng tài liệu bạn được phép chia sẻ. Không đưa mật khẩu, số tài khoản, lương, thông tin cá nhân của khách vào brain.

## Cài thủ công (phương án dự phòng)

### Bước 1. Tải repo về máy

- Cách dễ nhất: tải ZIP tại https://github.com/samnguyen80/second-brain-generator/archive/refs/heads/main.zip rồi giải nén. Hoặc mở https://github.com/samnguyen80/second-brain-generator, bấm Code → Download ZIP.
- Nếu đã dùng git: `git clone https://github.com/samnguyen80/second-brain-generator.git`.

### Bước 2. Cài skill

Chọn một trong hai cách.

Claude Code (dòng lệnh, macOS, Linux hoặc Windows):

```bash
mkdir -p ~/.claude/skills
cp -R skills/second-brain-generator ~/.claude/skills/
```

Lệnh trên chạy trong thư mục repo vừa giải nén. Trên Windows, chép thư mục `skills/second-brain-generator` vào `%USERPROFILE%\.claude\skills\` bằng File Explorer.

Claude Cowork hoặc Claude Desktop:

- Cách A (cài skill): nén thư mục `skills/second-brain-generator` thành file ZIP (trên Mac: chuột phải, chọn Nén; trên Windows: chuột phải, chọn Gửi tới, Thư mục nén). Trong ứng dụng Claude, vào Cài đặt, tìm mục Skills (hoặc Capabilities), chọn tải skill lên và chọn file ZIP. Tên mục có thể khác tuỳ phiên bản ứng dụng.
- Cách B (không cần cài): mở chế độ làm việc với thư mục (Cowork), chọn thư mục repo này, rồi gõ: `Đọc skills/second-brain-generator/SKILL.md và làm theo để tạo brain cho tôi.`

Codex (CLI hoặc app): chép `skills/second-brain-generator` vào `~/.agents/skills/second-brain-generator`, sau đó mở thư mục brain và dùng `codex`. Brain có `AGENTS.md` để Codex đọc luật làm việc.

ChatGPT Desktop: tạo một Project, dán `chatgpt-project-instructions.md` vào Instructions. Với gói Free, ngày đầu tải `CLAUDE.md` (hoặc `AGENTS.md`), `ABOUT-ME.md`, `ABOUT-BUSINESS.md`; ngày sau tải `ROLE-GUIDE.md`, `SKILLS.md`. Đây là bộ vừa đúng 5 slot Free và trần 3 lượt tải/ngày; ChatGPT không cài local skill hay tự sửa thư mục trên máy. Xem `docs/ho-tro-ung-dung.md`.

### Bước 3. Tạo brain

Trong Claude Code, mở Terminal ở thư mục bạn muốn đặt brain rồi chạy `claude`. Trong Cowork/Desktop, mở một cuộc trò chuyện mới. Sau đó gõ:

```
Tạo second brain cho tôi.
```

Claude sẽ hỏi lần lượt (mỗi lượt tối đa 4 câu):

1. Brain viết bằng tiếng Việt hay tiếng Anh. Đây là thiết lập đầu ra, không phải thông tin doanh nghiệp.
2. Tên doanh nghiệp.
3. Ngành hàng: thời trang, F&B, dịch vụ (sự kiện, marketing, in ấn), sản xuất, hoặc ngành khác.
4. Website hoặc trang bán hàng chính (chưa có cũng được).
5. Vị trí của bạn: CEO, Manager, Marketing, Sales, Engineer hoặc CS.
6. Công việc chính: chọn 3 đến 5 việc từ danh sách gợi ý theo vai trò và ngành.

Sau đó là vài câu bối cảnh có thể bỏ qua (quy mô, kênh bán, mục tiêu quý, quyết định đang phân vân) và danh sách tài liệu bạn được phép đưa vào. Claude tóm tắt lại để bạn xác nhận rồi mới tạo thư mục.

Kết quả là một thư mục gồm:

- `CLAUDE.md` và `AGENTS.md`: cùng luật làm việc cho Claude và Codex.
- `ABOUT-BUSINESS.md`, `ABOUT-ME.md`, `ROLE-GUIDE.md`: bối cảnh doanh nghiệp, cá nhân, vai trò.
- `.claude/skills/`: quy trình theo công việc bạn chọn, luôn có sẵn quy trình decision brief.
- `SETUP.md`: hướng dẫn mở brain bằng Claude, Codex hoặc ChatGPT, bằng tiếng Việt.
- `CHATGPT-PROJECT.md`: hướng dẫn dùng brain trong một ChatGPT Project.

## Thử ngay với một quyết định thật

Mở thư mục brain vừa tạo bằng Claude và gõ:

```
Lập decision brief cho câu hỏi: <việc bạn đang phân vân>
```

Trợ lý hỏi phần còn thiếu trước (mục tiêu, biên lợi nhuận, tồn kho, đội ngũ làm được bao nhiêu), rồi lập bản tóm tắt sáu phần: vấn đề, dữ kiện và phần còn thiếu, phương án, đánh đổi, khuyến nghị có điều kiện, và phần để bạn chốt. Trợ lý không chọn thay bạn.

Xem bản mẫu: `examples/ceo/70-decisions/2026-12-01-uu-tien-quy-1.md`.

## CEO tạo brain cho nhân viên

Mỗi người một brain riêng. Cách làm:

1. Tạo brain cho chính bạn trước. Phần thông tin doanh nghiệp sẽ được dùng lại.
2. Gõ: `Tạo brain cho nhân viên phụ trách <vai trò>.` Claude chỉ hỏi phần vị trí, công việc chính, tài liệu được phép cho người đó.
3. Quyết định cho từng người: được dùng tài liệu nào, tự quyết được gì, việc gì phải xin duyệt. Tài liệu cho Marketing không tự động dùng được cho CS.
4. Không đưa vào brain nhân viên: lương, đánh giá người khác, doanh thu và tiền mặt (nếu bạn không muốn chia sẻ), thông tin cá nhân của khách.
5. Giao thư mục cho nhân viên cùng file `HANDOVER.md`. Nhân viên đọc `SETUP.md`, điền phần "Còn thiếu" trong `ABOUT-ME.md`.

Chi tiết: `docs/tao-brain-cho-nhan-vien.md`.

## Xem brain mẫu

Thư mục `examples/` có 6 brain hoàn chỉnh cho shop thời trang hư cấu "Áo Mây". Mỗi brain có 3 quy trình riêng của vai trò cộng decision brief, và một bản đầu ra mẫu. Brain Engineer viết bằng tiếng Anh để minh hoạ lựa chọn ngôn ngữ. Xem `examples/README.md`.

## Câu hỏi thường gặp

### Brain có gửi dữ liệu của tôi đi đâu không?

Brain chỉ là thư mục file trên máy bạn. Khi bạn dùng Claude, nội dung bạn mở trong phiên được gửi tới dịch vụ Claude để xử lý như mọi cuộc chat. Vì vậy chỉ đưa vào brain tài liệu bạn được phép chia sẻ.

### Tôi không biết dùng dòng lệnh thì sao?

Dùng Claude Cowork/Desktop, cách B ở Bước 2. Không cần cài gì thêm.

### Brain sai thông tin thì sửa thế nào?

Mở file `ABOUT-BUSINESS.md` hoặc `ABOUT-ME.md` bằng bất kỳ trình soạn thảo nào và sửa. Đổi nhãn "Giả định" thành "Dữ kiện" khi đã xác nhận.

### Có cần git không?

Không bắt buộc. Nếu dùng git để sao lưu, chỉ đẩy lên kho riêng tư.

Hướng dẫn chi tiết hơn: `docs/huong-dan-thiet-lap.md`.

## Giấy phép

MIT, xem `LICENSE`.
