# ADR-002: Bảo Mật Liên Kết Cá Nhân Hóa & Động Cơ Tokenized RSVP

## Trạng Thái
**Đã chấp nhận (Accepted)**

## Ngày Lập
27/07/2026

## Bối Cảnh
Phương thức mời cưới qua web truyền thống thường sử dụng một form đăng ký công khai duy nhất hoặc sử dụng ID tăng dần dạng số (ví dụ: `inviteme.app/rsvp?guestId=105`). Cách làm này tồn tại 2 lỗ hổng bảo mật nghiêm trọng:
1. **Lỗ hổng dò quét dữ liệu (ID Enumeration / Insecure Direct Object Reference)**: Kẻ xấu có thể thay đổi ID trên URL để xem danh sách khách, số điện thoại và thông tin cá nhân của người khác.
2. **Dữ liệu giả mạo (Spam/Fake RSVPs)**: Bất kỳ ai cũng có thể điền form công khai, gây sai lệch số lượng mâm tiệc của cặp đôi.

Hệ thống InviteMe đòi hỏi cơ chế liên kết cá nhân hóa vừa tiện lợi cho khách mời (không cần đăng nhập tài khoản phức tạp), vừa đảm bảo an toàn tuyệt đối thông tin riêng tư.

## Quyết Định
Chúng tôi quyết định áp dụng mô hình **Liên kết Cá nhân hóa dựa trên Token Mã hóa (Cryptographic Tokenized Link Architecture)**:
- Mỗi khách mời được sinh một chuỗi **Token SHA-256 ngẫu nhiên 256-bit entropy** duy nhất (ví dụ: `https://inviteme.app/e/wedding-2026?token=a8f9c1d3e5f7...`).
- Token hoạt động như một vé mời cá nhân độc bản: Chỉ người sở hữu đường dẫn chứa Token mới xem được đúng tên mình và giới hạn số người đi kèm.
- Khi khách mở thiệp, Backend kiểm tra Token trong Redis Cache và xác thực tính hợp lệ mà không yêu cầu mật khẩu.

## Đánh Giá Kết Quả
- **Bảo mật tuyệt đối**: Độ dài 256-bit ngăn chặn hoàn toàn các cuộc tấn công dò quét URL brute-force.
- **Trải nghiệm mượt mà**: Khách mời chỉ cần 1 click là xem được thiệp cá nhân mà không phải nhớ tên đăng nhập hay mật khẩu.
- **Ngăn chặn spam**: Form RSVP bị khóa chặt theo Token, loại bỏ hoàn toàn khả năng người lạ gửi phản hồi giả mạo.
