---
name: quote-builder
description: Lập báo giá đồng phục doanh nghiệp từ bảng giá — nhắc lại nhu cầu, bảng sản phẩm và đơn giá theo bậc số lượng, tuỳ chọn thêu in, điều khoản giao và thanh toán, việc cần CEO duyệt, tin nhắn gửi kèm. Use when the user says "lập báo giá", "báo giá đồng phục", "khách hỏi giá", "make a quote", "quotation".
---

# Lập báo giá đồng phục

## Khi nào dùng

Khách doanh nghiệp hỏi giá đồng phục.

## Đầu vào

- Nhu cầu: sản phẩm, số lượng mỗi mẫu, logo (thêu hay in, mấy vị trí), ngày cần hàng.
- Bảng giá và điều khoản: `40-sources/bang-gia-dong-phuc.md` (bắt buộc).

## Các bước

1. Nhắc lại nhu cầu trong 2–3 dòng. Thiếu thông tin nào (số lượng theo size, vị trí logo, ngày cần hàng) thì hỏi anh Tín trước.
2. Chọn đơn giá theo bậc số lượng của từng mẫu. Ghi rõ dòng bảng giá đã dùng.
3. Tính tuỳ chọn thêm (thêu, in, mẫu duyệt thứ hai).
4. Tính tổng chưa VAT, tiền cọc 50%.
5. Thời gian giao: 15–20 ngày làm việc kể từ khi duyệt mẫu và nhận cọc. Đặt cạnh ngày khách cần. Không kịp thì đánh dấu "đơn gấp — cần CEO duyệt", không tự hứa.
6. Liệt kê mọi điểm cần CEO duyệt (giảm giá, đơn gấp, điều khoản thanh toán khác).
7. Soạn tin nhắn gửi kèm: ngắn, có tổng tiền, thời gian, bước tiếp theo (duyệt mẫu, cọc).

## Đầu ra

File `20-drafts/bao-gia-<ma-khach>-YYYY-MM-DD.md`.

## Giới hạn

- Không bao giờ tự đặt giá, tự giảm giá, tự hứa ngày giao ngoài bảng giá.
- Bảng giá không có trong `40-sources/` thì dừng và hỏi.
- Bản nháp; anh Tín kiểm tra và tự gửi khách.
- Không ghi số điện thoại, email, mã số thuế của khách trong brain.
