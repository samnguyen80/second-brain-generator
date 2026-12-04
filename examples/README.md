# Brain mẫu: shop thời trang "Áo Mây"

Sáu brain mẫu cho một doanh nghiệp hư cấu. Tên doanh nghiệp, tên người, số liệu, chính sách, bảng giá trong thư mục này đều là giả định để minh hoạ; trùng với doanh nghiệp hay người thật là ngẫu nhiên. Website `aomay.example` dùng tên miền dành riêng cho ví dụ, không truy cập được.

## Doanh nghiệp

- Thời trang công sở nữ ở TP.HCM, 25 người, 2 cửa hàng, 1 kho.
- Bán qua website, Shopee, TikTok Shop, cửa hàng, và may đồng phục doanh nghiệp theo đơn.
- Mục tiêu quý 1/2027: xả tồn kho thu đông trước Tết, tăng khách mua lại, ra bộ sưu tập xuân đúng hẹn.

## Sáu brain

| Thư mục | Vai trò | Người dùng (hư cấu) | Ngôn ngữ | Quy trình riêng | Đầu ra mẫu |
|---|---|---|---|---|---|
| `ceo/` | CEO | Lan, người sáng lập | Tiếng Việt | weekly-business-review, delegation-brief, cash-and-stock-check | `70-decisions/2026-12-01-uu-tien-quy-1.md` |
| `manager/` | Manager | Phúc, quản lý vận hành | Tiếng Việt | weekly-team-plan, incident-review, one-on-one-prep | `70-decisions/2026-11-24-su-co-ban-vuot-ton-kho.md` |
| `marketing/` | Marketing | Vy, trưởng nhóm marketing | Tiếng Việt | campaign-brief, content-calendar, campaign-report | `20-drafts/chien-dich-xa-hang-thu-dong.md` |
| `sales/` | Sales | Tín, bán hàng và đồng phục | Tiếng Việt | quote-builder, follow-up-message, pipeline-review | `20-drafts/bao-gia-khach-b-2026-12-03.md` |
| `engineer/` | Engineer | Minh, kỹ thuật và website | Tiếng Anh | bug-triage, change-plan, tool-evaluation | `20-drafts/change-stock-sync-livestream.md` |
| `cs/` | CS | Hà, trưởng nhóm chăm sóc khách hàng | Tiếng Việt | reply-draft, return-exchange-case, voice-of-customer | `20-drafts/ca-dt-0412.md` |

Mọi brain đều có quy trình `decision-brief`.

## Điều đáng xem

- Nhãn Dữ kiện, Giả định, Còn thiếu trong `ceo/ABOUT-BUSINESS.md` và trong bản decision brief mẫu.
- Brain CEO có báo cáo doanh thu và tiền mặt; brain nhân viên dùng bản `ABOUT-BUSINESS.md` rút gọn, không có các số đó.
- Mỗi brain chỉ có tài liệu được phép cho vai trò đó trong `40-sources/` (Sales có bảng giá, CS có chính sách đổi trả, Engineer có danh sách hệ thống không kèm mật khẩu).
- Giới hạn quyết định trong từng `ROLE-GUIDE.md`, và quy trình đánh dấu việc "Cần CEO duyệt" thay vì tự quyết.
- Các đầu ra mẫu nối với nhau: sự cố bán vượt tồn kho (Manager) dẫn tới kế hoạch thay đổi (Engineer) và bước chốt số lượng khi livestream trong brief chiến dịch (Marketing).

## Dùng thử một brain mẫu

1. Chép một thư mục, ví dụ `examples/cs`, ra chỗ khác trên máy.
2. Mở bằng Claude Code (`cd` vào thư mục rồi chạy `claude`) hoặc chọn thư mục trong Claude Cowork/Desktop.
3. Thử: `Khách DT-0413 nhận áo ngày 25/11, hôm nay 04/12 muốn đổi size, áo giảm 30%. Xử lý ca này.` Trợ lý sẽ đối chiếu chính sách và trả lời là đã quá 7 ngày (mục 1.1), đề xuất cách nói với khách, và gợi ý chuyển quản lý nếu khách xin ngoại lệ.

Mỗi brain cũng có `SETUP.md` hướng dẫn chi tiết.
