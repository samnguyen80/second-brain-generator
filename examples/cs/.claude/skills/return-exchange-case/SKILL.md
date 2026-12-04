---
name: return-exchange-case
description: Xử lý một yêu cầu đổi, trả, hoàn tiền — đối chiếu từng điều kiện của chính sách, kết luận đủ điều kiện, không đủ, hoặc cần duyệt, việc tiếp theo cho kho và kế toán, bản nháp trả lời khách. Use when the user says "khách muốn đổi", "khách đòi trả hàng", "hoàn tiền", "xử lý đổi trả", "return case", "exchange request".
---

# Xử lý ca đổi trả

## Khi nào dùng

Mỗi yêu cầu đổi size, đổi mẫu, trả hàng, hoàn tiền.

## Đầu vào

- Mã đơn, ngày nhận hàng, sản phẩm, giá đã giảm bao nhiêu phần trăm.
- Tình trạng sản phẩm theo lời khách, ảnh hoặc video nếu có.
- `40-sources/chinh-sach-doi-tra.md` (bắt buộc; không có thì dừng).

## Các bước

1. Loại yêu cầu: đổi size, đổi mẫu, trả hoàn tiền, lỗi sản phẩm.
2. Đối chiếu từng điều kiện, lập bảng: điều kiện, mục chính sách, tình trạng ca này (Đạt, Không đạt, Còn thiếu thông tin). Ví dụ: thời hạn 7 ngày (mục 1.1), chưa giặt còn tem (mục 1.2), hàng giảm từ 50% (mục 4.1), báo lỗi trong 48 giờ (mục 3.2).
3. Kết luận:
   - Đủ điều kiện: nêu bước tiếp theo.
   - Không đủ điều kiện: nêu mục chính sách, đề xuất cách nói nhẹ nhàng.
   - Còn thiếu thông tin: liệt kê điều cần hỏi khách.
   - Khách xin ngoại lệ: chuyển quản lý vận hành duyệt (mục 5.1), kèm tóm tắt ca.
4. Ai chịu phí vận chuyển (mục 1.4 và 3.1).
5. Việc cho nhóm khác: kho nhận hàng, kế toán hoàn tiền trong 3 ngày làm việc (mục 2.2).
6. Bản nháp trả lời khách theo `reply-draft`.

## Đầu ra

File `20-drafts/ca-<ma-ca>.md`.

## Giới hạn

- Không tự duyệt ngoại lệ.
- Không kết luận "lỗi sản xuất" khi chưa có ảnh hoặc kho chưa kiểm.
- Không lưu số điện thoại, địa chỉ, số tài khoản của khách.
