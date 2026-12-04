---
type: incident-review
date: 2026-11-24
status: open
owner: Quản lý vận hành
---

# Sự cố: bán vượt tồn kho trên sàn trong buổi livestream 22/11

Ví dụ hư cấu, minh hoạ đầu ra của quy trình `incident-review`.

## Dòng thời gian (22/11/2026)

| Giờ | Việc xảy ra | Nguồn |
|---|---|---|
| 20:00 | Bắt đầu livestream trên TikTok Shop, giới thiệu áo sơ mi thu đông giảm giá | Lịch marketing |
| 20:15–20:40 | Đơn tăng mạnh trên TikTok Shop và Shopee cùng lúc | Phần mềm bán hàng |
| 20:45 | Kho báo mẫu sơ mi trắng size M đã hết trên kệ | Trưởng ca kho |
| 21:00 | Phần mềm đồng bộ tồn kho lên sàn, sản phẩm mới chuyển "hết hàng" | Phần mềm bán hàng |
| 23/11 sáng | Đếm được 14 đơn không có hàng để giao | Báo cáo kho |

## Tác động

- 14 đơn bị huỷ hoặc phải đổi mẫu — Dữ kiện (báo cáo kho).
- 3 đánh giá 1 sao trên sàn nhắc tới việc huỷ đơn — Dữ kiện (chăm sóc khách hàng báo).
- Ảnh hưởng tới điểm vận hành của gian hàng — Còn thiếu (chờ sàn cập nhật).

## Nguyên nhân

| Đã xác nhận | Nghi ngờ (Giả định), cách kiểm |
|---|---|
| Tồn kho đồng bộ lên sàn 30 phút một lần | Số lượng mở bán trên livestream lấy từ số tồn cuối ngày hôm trước, chưa trừ đơn trong ngày — kiểm bằng cách so số tồn lúc 19:30 và số mở bán |
| Hàng giảm giá được bán cùng lúc trên hai sàn, không chia hạn mức riêng | Phần mềm có thể đặt hạn mức theo kênh — nhờ kỹ thuật kiểm tra |

Vì sao tới cùng: livestream tạo đơn nhanh hơn chu kỳ đồng bộ; quy trình chuẩn bị livestream chưa có bước khoá số lượng theo kênh.

## Cách sửa

| Việc | Phụ trách | Hạn | Cách biết đã hiệu quả |
|---|---|---|---|
| Thêm bước vào quy trình chuẩn bị livestream: chốt số lượng mở bán cho từng kênh lúc 19:00, chỉ dùng 80% tồn thực | Quản lý vận hành + trưởng nhóm marketing | 30/11 | 3 buổi livestream tới không có đơn bán vượt |
| Kỹ thuật lập kế hoạch thay đổi: đồng bộ tồn kho nhanh hơn trong giờ livestream, hoặc đặt hạn mức theo kênh | Kỹ thuật | 06/12 | Có bản kế hoạch thay đổi để CEO duyệt |
| Chăm sóc khách hàng soạn tin xin lỗi kèm ưu đãi cho 14 khách (bản nháp, quản lý duyệt) | Trưởng nhóm CSKH | 25/11 | Tin đã gửi sau khi duyệt |

## Cần CEO duyệt

- Ưu đãi xin lỗi cho 14 khách nếu tổng giá trị vượt 1 triệu đồng mỗi đơn (theo giới hạn trong `ROLE-GUIDE.md`).
