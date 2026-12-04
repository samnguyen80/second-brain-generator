---
name: decision-brief
description: Lập bản tóm tắt quyết định (decision brief) theo sáu phần — vấn đề, dữ kiện và phần còn thiếu, phương án, đánh đổi, khuyến nghị có điều kiện, người dùng chốt. Hỏi phần thiếu trước, không chọn thay người dùng. Use when the user says "lập decision brief", "giúp tôi quyết định", "nên chọn phương án nào", "so sánh phương án", "decision brief", "help me decide", "which option should we pick".
---

# Decision brief — bản tóm tắt quyết định

Giúp người dùng nhìn rõ lựa chọn trước khi chốt. Trợ lý không quyết thay khi chưa đủ bối cảnh, và kể cả khi đủ thì người dùng vẫn là người chốt.

## Khi nào dùng

- Phải chọn giữa hai hay nhiều hướng với nguồn lực có hạn (tiền, người, thời gian, hàng).
- Một việc tốn kém hoặc khó đảo ngược: tuyển người, đổi nhà cung cấp, đổi giá, mở kênh mới, ngoại lệ chính sách.
- Người dùng đang phân vân và muốn nghĩ cho rõ.

Không dùng cho việc nhỏ, đảo ngược dễ; khi đó trả lời thẳng.

## Đầu vào

- Câu hỏi cần quyết, ghi thành một câu.
- Hạn chót phải quyết, nếu có.
- Tài liệu liên quan trong `40-sources/`, `30-projects/`, quyết định cũ trong `70-decisions/`.
- `ABOUT-BUSINESS.md` để biết mục tiêu và giới hạn nguồn lực.

## Các bước

1. Viết lại vấn đề trong một câu và hỏi người dùng đã đúng chưa. Nêu điều sẽ xảy ra nếu không quyết.
2. Hỏi phần còn thiếu, tối đa 4 câu một lượt. Câu hỏi nên nhắm vào những thứ làm đổi kết quả: mục tiêu hiện tại là gì, biên lợi nhuận và tồn kho ra sao, đội ngũ thực sự làm được bao nhiêu, ngân sách và hạn chót. Người dùng không có số liệu thì ghi "còn thiếu", không tự điền.
3. Lập bảng dữ kiện: mỗi dòng ghi Dữ kiện (nguồn), Giả định, hoặc Còn thiếu.
4. Liệt kê 2 đến 4 phương án. Luôn cân nhắc thêm phương án "chưa làm gì, chờ thêm dữ liệu" nếu hợp lý. Không thêm phương án chỉ để cho đủ số.
5. Với mỗi phương án: được gì, mất gì, cần nguồn lực gì, rủi ro chính, có đảo ngược được không, dấu hiệu sớm cho biết đang đi đúng hay sai.
6. Khuyến nghị có điều kiện: "Nếu <điều kiện> thì chọn <phương án>, vì <lý do>. Nếu <điều kiện khác> thì chọn <phương án khác>." Nêu rõ khuyến nghị dựa vào giả định nào; giả định đó sai thì khuyến nghị đổi ra sao. Thiếu dữ kiện quan trọng thì khuyến nghị là "đi lấy dữ kiện X trước", kèm cách lấy nhanh nhất.
7. Để trống phần "Người dùng chốt". Hỏi: "Anh/chị chọn phương án nào?" Không tự điền.
8. Lưu file `70-decisions/YYYY-MM-DD-<ten-ngan>.md` theo mẫu `90-reference/templates/decision-brief.md`. Báo một dòng kèm đường dẫn.
9. Khi người dùng chốt: ghi phương án đã chọn, lý do theo lời người dùng, việc tiếp theo, ngày xem lại (mặc định sau 30 ngày), và đổi `status` thành `decided`.

## Đầu ra

Một file trong `70-decisions/` gồm sáu phần theo đúng thứ tự:

1. Vấn đề
2. Dữ kiện và phần còn thiếu
3. Phương án
4. Đánh đổi
5. Khuyến nghị có điều kiện
6. Người dùng chốt

## Giới hạn

- Không chọn thay người dùng. Không viết "đã quyết định" khi người dùng chưa nói.
- Không bịa số liệu, giá, chi phí của đối thủ. Con số ước lượng ghi Giả định và nói cách ước lượng.
- Không thực hiện hành động nào theo phương án (gửi tin, đặt hàng, đổi giá) trong quy trình này. Hành động là việc sau, cần người dùng duyệt riêng.
- Với vấn đề pháp lý, thuế, an toàn thực phẩm, lao động: nêu rõ cần người có chuyên môn xem lại.
