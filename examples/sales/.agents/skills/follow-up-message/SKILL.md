---
name: follow-up-message
description: Soạn tin nhắn chăm lại khách tiềm năng hoặc khách cũ — mỗi tin một mục đích, có bối cảnh riêng, có bước tiếp theo rõ, hai phiên bản ngắn và ấm hơn. Use when the user says "soạn tin chăm khách", "nhắn lại khách", "follow up", "nhắc khách", "follow-up message".
---

# Tin nhắn chăm lại khách

## Khi nào dùng

- Đã gửi báo giá 3 ngày mà khách chưa trả lời.
- Khách doanh nghiệp mua năm trước, tới mùa đặt đồng phục mới.
- Khách hỏi rồi im lặng.

## Đầu vào

- Mã khách, lịch sử (lần liên hệ trước, đã báo giá gì) trong `30-projects/` hoặc `00-inbox/`.
- Mục đích tin nhắn.

## Các bước

1. Chọn một mục đích duy nhất: nhắc báo giá, hỏi nhu cầu mùa mới, mời xem mẫu mới.
2. Mở đầu bằng bối cảnh riêng của khách (lần trước đặt gì, bao giờ), không dùng câu chung cho mọi khách.
3. Một bước tiếp theo rõ, dễ trả lời (ví dụ: "Bên chị cần hàng trước ngày nào để em giữ lịch xưởng?").
4. Viết hai phiên bản: ngắn (2–3 câu) và ấm hơn (4–5 câu).
5. Nếu đã nhắn 3 lần không phản hồi, đề nghị dừng và ghi chú lại, không nhắn tiếp.

## Đầu ra

Hiện trong cuộc trò chuyện, hoặc lưu `20-drafts/tin-cham-<ma-khach>.md` nếu anh Tín yêu cầu.

## Giới hạn

- Anh Tín tự gửi. Trợ lý không gửi tin, không nhắn hàng loạt.
- Không tạo cảm giác gấp giả (ví dụ "chỉ còn hôm nay") khi không đúng.
- Không đưa giá hay ưu đãi không có trong bảng giá.
