# Tạo brain cho nhân viên

Dành cho chủ doanh nghiệp hoặc quản lý muốn mỗi nhân viên có một trợ lý hiểu việc của họ.

## Trước khi bắt đầu

- Bạn đã có brain cho chính mình. Phần thông tin doanh nghiệp sẽ được dùng lại, khỏi hỏi lại.
- Bạn đã dùng brain của mình ít nhất vài ngày, để biết điều gì hữu ích và điều gì cần chỉnh.
- Nhân viên biết và đồng ý dùng trợ lý AI trong công việc.

## Các bước

1. Mở Claude ở thư mục chứa brain của bạn (hoặc thư mục bạn muốn đặt các brain nhân viên).
2. Gõ: `Tạo brain cho nhân viên phụ trách <vai trò>. Dùng lại thông tin doanh nghiệp trong <đường dẫn brain của tôi>/ABOUT-BUSINESS.md.`
3. Trả lời các câu hỏi về vị trí, công việc chính, tài liệu được phép. Phần cá nhân (xưng hô, cách muốn làm việc) để trống cho nhân viên tự điền.
4. Khi Claude hỏi về giới hạn quyết định, trả lời cụ thể:
   - Nhân viên tự quyết được gì.
   - Việc gì cần quản lý duyệt.
   - Việc gì cần bạn duyệt.
   Ví dụ cho bán hàng: tự báo giá theo bảng giá; giảm giá ngoài bảng giá hoặc đơn gấp phải xin CEO duyệt.
5. Kiểm tra thư mục được tạo, đặc biệt `ABOUT-BUSINESS.md` và `40-sources/`: chỉ có thông tin bạn muốn chia sẻ với người này.
6. Giao thư mục cho nhân viên cùng file `HANDOVER.md`.

## Đưa gì vào, giữ gì lại

| Đưa vào brain nhân viên | Giữ lại |
|---|---|
| Thông tin doanh nghiệp nhân viên được biết | Lương, thưởng, đánh giá của người khác |
| Chính sách, bảng giá, quy trình họ dùng hằng ngày | Ghi chú riêng của chủ doanh nghiệp, giấy tờ ngân hàng, nhà đầu tư |
| Vai trò, việc chính, kết quả cần đạt | Thông tin cá nhân của khách (số điện thoại, địa chỉ, giấy tờ) |
| Giới hạn quyết định | Mật khẩu, tài khoản quản trị |

Mỗi vai trò một danh sách tài liệu riêng. Tài liệu cho Marketing không tự động dùng được cho CS.

Ví dụ trong `examples/`: brain CEO có báo cáo doanh thu và tiền mặt; brain Marketing, Sales, CS, Manager, Engineer dùng bản thông tin doanh nghiệp rút gọn, không có các số đó.

## Sau khi giao

- Brain là của nhân viên. Không đọc brain của nhân viên khi chưa có thoả thuận. Kiến thức chung của công ty nên nằm trong tài liệu chung, không nằm trong brain cá nhân.
- Khi chính sách hoặc bảng giá thay đổi, cập nhật file trong `40-sources/` của từng brain liên quan, hoặc đặt tài liệu chung ở một thư mục dùng chung và để brain trỏ tới đó.
- Sau 2 tuần, hỏi nhân viên: quy trình nào dùng nhiều, quy trình nào thừa, việc nào nên có quy trình mới. Chạy lại skill để tạo thêm quy trình khi cần.

## Thứ tự gợi ý cho doanh nghiệp 20–30 người

1. CEO (bạn).
2. Người quản lý vận hành hoặc người bạn giao việc nhiều nhất.
3. Trưởng nhóm có nhiều việc lặp lại nhất: thường là chăm sóc khách hàng hoặc bán hàng.
4. Các vai trò còn lại khi ba brain đầu đã chạy ổn.
