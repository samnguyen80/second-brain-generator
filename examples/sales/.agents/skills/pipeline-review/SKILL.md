---
name: pipeline-review
description: Rà danh sách cơ hội bán hằng tuần — xếp theo giai đoạn và giá trị, tìm cơ hội đứng yên trên 14 ngày, bước tiếp theo cho từng cơ hội lớn, dự báo có ghi cách tính. Use when the user says "rà pipeline", "xem các đơn đang theo", "cơ hội bán tuần này", "pipeline review", "sales pipeline".
---

# Rà cơ hội bán hằng tuần

## Khi nào dùng

Sáng thứ Hai, trước khi báo cáo CEO.

## Đầu vào

Danh sách cơ hội anh Tín dán vào hoặc xuất từ bảng theo dõi: mã khách, sản phẩm, số lượng, giá trị dự kiến, giai đoạn (đã hỏi, đã báo giá, đang duyệt mẫu, đã cọc), ngày liên hệ gần nhất.

## Các bước

1. Bảng theo giai đoạn: số cơ hội, tổng giá trị.
2. Cơ hội đứng yên trên 14 ngày: đề nghị nhắn lại (dùng `follow-up-message`) hoặc đóng.
3. 5 cơ hội lớn nhất: bước tiếp theo, hạn, điều đang chặn.
4. Dự báo tháng: tính theo cách đơn giản, ghi rõ là Giả định, ví dụ "đã cọc 100%, đang duyệt mẫu 60%, đã báo giá 25%" và nói tỷ lệ này là ước lượng cần chỉnh theo số thật của các tháng trước.
5. Lịch xưởng: tổng số lượng các đơn có thể chốt trong 3 tuần tới; nếu lớn, nhắc anh Tín hỏi quản lý vận hành về công suất xưởng.

## Đầu ra

File `10-daily/YYYY-Www-co-hoi-ban.md`.

## Giới hạn

- Ghi theo mã khách.
- Không trình bày dự báo như số chắc chắn.
