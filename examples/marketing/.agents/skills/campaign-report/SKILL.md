---
name: campaign-report
description: Đọc kết quả chiến dịch — bảng số đo được có nguồn, so với mục tiêu trong brief, điều có vẻ hiệu quả (ghi là giả định), khuyến nghị giữ, sửa hay dừng, điều nên thử tiếp. Use when the user says "đọc kết quả chiến dịch", "báo cáo chiến dịch", "chiến dịch chạy thế nào", "campaign report", "campaign results".
---

# Báo cáo chiến dịch

## Khi nào dùng

Giữa chiến dịch (để quyết giữ, sửa, dừng) và sau khi kết thúc.

## Đầu vào

- Số xuất từ trình quản lý quảng cáo, sàn, website, phần mềm bán hàng (chị Vy dán vào hoặc lưu trong `00-inbox/`).
- Brief chiến dịch trong `20-drafts/`.

## Các bước

1. Bảng kết quả: chỉ số, giá trị, nguồn. Không tự cộng gộp số giữa các nền tảng khác cách đo (ví dụ: lượt chuyển đổi trên quảng cáo và đơn thật trong phần mềm) mà không ghi chú.
2. So với mục tiêu và điều kiện dừng trong brief.
3. Điều có vẻ hiệu quả hoặc không, ghi rõ là Giả định, kèm cách kiểm chứng (ví dụ: chạy lại cùng mẫu quảng cáo với ngân sách nhỏ).
4. Khuyến nghị cho từng nhóm quảng cáo hoặc kênh: giữ, sửa, dừng, kèm điều kiện.
5. Một hoặc hai điều nên thử ở chiến dịch sau.
6. Nếu cần chuyển ngân sách lớn, đề nghị chạy `decision-brief`.

## Đầu ra

File `20-drafts/bao-cao-chien-dich-<ten-ngan>.md`.

## Giới hạn

- Không gán doanh thu cho một kênh khi không có dữ liệu theo dõi chứng minh.
- Không kết luận từ dưới 3 ngày dữ liệu hoặc dưới 30 đơn, nói "chưa đủ dữ liệu".
- Không tự bật, tắt, chỉnh quảng cáo.
