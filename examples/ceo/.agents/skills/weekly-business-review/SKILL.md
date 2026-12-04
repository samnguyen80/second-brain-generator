---
name: weekly-business-review
description: Tổng kết kinh doanh tuần cho CEO Áo Mây — đặt số liệu tuần cạnh tuần trước và mục tiêu quý, chọn 3 vấn đề lớn nhất, nêu câu hỏi cần hỏi đội. Use when the user says "tổng kết tuần", "xem số tuần này", "review tuần", "weekly review", "weekly business review".
---

# Tổng kết kinh doanh tuần

## Khi nào dùng

Sáng thứ Hai hoặc chiều thứ Sáu, khi chị Lan có số liệu tuần từ kế toán, quản lý vận hành và marketing.

## Đầu vào

- Số liệu tuần chị Lan dán vào hoặc file trong `40-sources/`: doanh thu theo kênh, số đơn, tỷ lệ đổi trả, tồn kho thu đông còn lại, chi phí quảng cáo, tiền mặt.
- Bản tổng kết tuần trước trong `10-daily/` (nếu có).
- Mục tiêu quý trong `ABOUT-BUSINESS.md`.

## Các bước

1. Lập bảng số liệu tuần. Mỗi dòng ghi nguồn. Số nào chị không đưa thì ghi "Còn thiếu", không ước lượng thay.
2. So với tuần trước và với mục tiêu quý (ví dụ: tồn kho thu đông phải giảm khoảng 200 sản phẩm mỗi tuần để về dưới 1.000 trước Tết; con số này là phép chia từ mục tiêu, ghi rõ là Giả định về tốc độ đều).
3. Chọn 3 chênh lệch lớn nhất giữa thực tế và mục tiêu. Với mỗi chênh lệch:
   - Điều đã biết (Dữ kiện).
   - Điều đang đoán (Giả định), ví dụ nguyên nhân.
   - Điều còn thiếu để kết luận.
   - Một câu hỏi để chị hỏi trưởng nhóm phụ trách.
4. Nếu một chênh lệch cần chọn hướng xử lý, đề nghị chạy `decision-brief`.
5. Nếu tuần này chỉ có một tuần số liệu, không nói "xu hướng". Nói "chưa đủ dữ liệu để thấy xu hướng".

## Đầu ra

File `10-daily/YYYY-Www-tong-ket-tuan.md`:

```
# Tổng kết tuần <Www>
## Số liệu (bảng: chỉ số, tuần này, tuần trước, mục tiêu, nguồn)
## 3 vấn đề lớn nhất
## Câu hỏi cho đội (theo vai trò)
## Đề nghị decision brief (nếu có)
```

## Giới hạn

- Không gửi file này cho ai. Chị Lan tự quyết chia sẻ phần nào.
- Không kết luận nguyên nhân từ một tuần số liệu.
- Doanh thu và tiền mặt là thông tin của CEO, không chép sang brain nhân viên.
