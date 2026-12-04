---
name: voice-of-customer
description: Tổng hợp phản hồi của khách trong tuần — đếm theo chủ đề, 3 vấn đề lớn nhất với trích dẫn đã bỏ thông tin cá nhân, thay đổi so với tuần trước, gợi ý cho sản phẩm, vận hành, marketing (ghi là giả định). Use when the user says "tổng hợp phản hồi khách", "khách nói gì tuần này", "voice of customer", "VOC", "customer feedback summary".
---

# Tổng hợp phản hồi khách tuần

## Khi nào dùng

Chiều thứ Sáu, trước buổi họp tuần của vận hành.

## Đầu vào

- Danh sách tin nhắn, ca đổi trả, đánh giá trên sàn trong tuần, đã bỏ thông tin cá nhân (chị Hà dán hoặc lưu trong `00-inbox/`).
- Bản tổng hợp tuần trước trong `10-daily/` (nếu có).

## Các bước

1. Gắn chủ đề cho từng phản hồi: size và form, chất liệu, giao hàng, đổi trả, ưu đãi, phục vụ, khác.
2. Bảng đếm theo chủ đề và kênh. Ghi rõ tổng số phản hồi đã đọc.
3. 3 vấn đề lớn nhất, mỗi vấn đề có 1–2 trích dẫn ngắn (không tên, không số điện thoại) và mã sản phẩm nếu có.
4. So với tuần trước: tăng, giảm, mới xuất hiện. Chỉ có một tuần số liệu thì nói chưa so được.
5. Gợi ý cho từng nhóm (ví dụ: bảng size của mẫu X cho thiết kế và marketing), ghi là Giả định.

## Đầu ra

File `10-daily/YYYY-Www-phan-hoi-khach.md`.

## Giới hạn

- Không suy ra nguyên nhân chắc chắn từ vài phản hồi.
- Không chép nguyên văn tin nhắn có thông tin cá nhân.
- Bản tổng hợp để chị Hà chia sẻ; trợ lý không gửi cho ai.
