---
name: cash-and-stock-check
description: Kiểm tra tiền mặt 8 tuần tới và tồn kho chậm bán, đưa 2–3 hướng xử lý kèm đánh đổi. Use when the user says "kiểm tra dòng tiền", "tiền mặt còn bao lâu", "tồn kho chậm bán", "hàng tồn", "cash check", "stock check".
---

# Kiểm tra tiền mặt và tồn kho

## Khi nào dùng

Đầu tháng, hoặc trước khi đặt hàng xưởng cho bộ sưu tập mới, hoặc khi tiền mặt giảm hai tháng liên tiếp.

## Đầu vào

- Tiền mặt hiện có (chị Lan đưa hoặc báo cáo trong `40-sources/`).
- Khoản thu dự kiến 8 tuần tới: doanh thu ước tính theo tuần, tiền đồng phục khách còn nợ.
- Khoản chi dự kiến: tiền xưởng may, lương (chỉ tổng, không chi tiết từng người), mặt bằng, quảng cáo, phí sàn.
- Báo cáo tồn kho theo nhóm sản phẩm.

## Các bước

1. Lập bảng 8 tuần: thu, chi, số dư cuối tuần. Chỉ dùng số chị đưa. Dòng nào là ước lượng thì ghi Giả định cạnh dòng đó.
2. Đánh dấu tuần nào số dư xuống dưới mức an toàn chị đặt (mặc định hỏi chị; nếu chị chưa đặt, đề nghị mức "đủ 8 tuần chi phí cố định" và ghi là Giả định).
3. Tồn kho: liệt kê nhóm sản phẩm tồn lâu hơn ngưỡng chị đặt (ví dụ 60 ngày), số lượng, giá vốn ước tính nếu có.
4. Đưa 2–3 hướng xử lý, ví dụ:
   - Chương trình xả hàng có chọn lọc (được: tiền về nhanh; mất: biên lợi nhuận, có thể ảnh hưởng hình ảnh giá).
   - Gộp combo với sản phẩm mới (được: giữ giá niêm yết; mất: chậm hơn, cần marketing làm thêm).
   - Hoãn một phần đơn đặt xưởng cho bộ sưu tập xuân (được: giữ tiền; mất: rủi ro thiếu hàng dịp Tết).
5. Ghi quyết định cần chốt và hạn chót. Nếu chị muốn so kỹ, chuyển sang `decision-brief`.

## Đầu ra

File `10-daily/YYYY-MM-DD-tien-mat-ton-kho.md`.

## Giới hạn

- Không phải tư vấn kế toán hay thuế. Câu hỏi về thuế: nói rõ cần kế toán xem lại.
- Không ghi lương từng người, số tài khoản ngân hàng.
- Không tự đặt, huỷ, hay hoãn đơn với xưởng.
