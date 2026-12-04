---
name: incident-review
description: Rà soát sự cố vận hành (bán vượt tồn kho, giao trễ, lệch kho, giao sai hàng) theo cách không đổ lỗi — dòng thời gian, tác động, nguyên nhân đã xác nhận và nghi ngờ, cách sửa có người và hạn. Use when the user says "rà soát sự cố", "viết báo cáo sự cố", "vì sao lại bị", "incident review", "post-mortem".
---

# Rà soát sự cố

## Khi nào dùng

Sau một sự cố ảnh hưởng tới khách hoặc tiền: bán vượt tồn kho, giao trễ hàng loạt, lệch kho khi kiểm kê, giao sai hàng.

## Đầu vào

- Dòng thời gian anh Phúc kể hoặc ghi chú trong `00-inbox/`.
- Bằng chứng: số đơn bị ảnh hưởng, ảnh chụp màn hình phần mềm, báo cáo kho.

## Các bước

1. Dòng thời gian: mốc giờ, việc xảy ra. Chỉ ghi điều có bằng chứng hoặc người trực tiếp thấy.
2. Tác động: bao nhiêu đơn, bao nhiêu khách, chi phí phát sinh (nếu biết), ảnh hưởng tới đánh giá trên sàn.
3. Nguyên nhân, tách hai cột:
   - Đã xác nhận (có bằng chứng).
   - Nghi ngờ (Giả định, cần kiểm tra thêm, ghi cách kiểm).
4. Hỏi "vì sao" tới khi chạm tới quy trình hoặc công cụ, không dừng ở một người.
5. Cách sửa: 1–3 việc, mỗi việc có vai trò phụ trách, hạn, cách biết đã hiệu quả. Việc cần đổi phần mềm thì ghi "chuyển kỹ thuật lập kế hoạch thay đổi".
6. Việc vượt quyền (theo `ROLE-GUIDE.md`) đưa vào mục "Cần CEO duyệt".

## Đầu ra

File `70-decisions/YYYY-MM-DD-su-co-<ten-ngan>.md`.

## Giới hạn

- Không nêu tên nhân viên; ghi theo vai trò.
- Không kết luận nguyên nhân khi chưa có bằng chứng.
- Không tự liên hệ khách bị ảnh hưởng; nếu cần, chuyển chăm sóc khách hàng với nội dung nháp.
