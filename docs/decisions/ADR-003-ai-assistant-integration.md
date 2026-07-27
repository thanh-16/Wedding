# ADR-003: Tích Hợp Trợ Lý AI Nội Dung (Google Gemini API & Fallback Templates)

## Trạng Thái
**Đã chấp nhận (Accepted)**

## Ngày Lập
27/07/2026

## Bối Cảnh
Cặp đôi thường gặp khó khăn trong việc viết lời mời thiệp cưới sao cho phù hợp với từng nhóm khách (người lớn tuổi cần văn phong trang trọng, bạn bè cần văn phong ấm áp hoặc vui nhộn). Ngoài ra, sau tiệc cưới, việc viết thư cảm ơn riêng biệt cho từng người tốn rất nhiều thời gian.

Hệ thống InviteMe cần một giải pháp AI tự động sinh văn bản cá nhân hóa thông minh nhưng vẫn đảm bảo tính ổn định và tốc độ phản hồi cho người dùng.

## Quyết Định
Chúng tôi quyết định tích hợp **Google Gemini LLM API** làm động cơ sinh văn bản AI chính, kết hợp với cơ chế **Mẫu sao lưu dự phòng (Fallback Templates)**:
- **Tích hợp API**: Sử dụng Google Gemini Java SDK / REST API trong module Backend `AIService`.
- **Thiết kế Prompt**: Đóng gói cácPrompt Template theo văn phong chọn trước (`Formal`, `Intimate/Warm`, `Funny/Playful`, `Traditional`).
- **Cơ chế Fallback Safety**: Nếu gọi Gemini API gặp sự cố timeout (sau 5 giây) hoặc vượt quá hạn mức Rate Limit, hệ thống tự động trả về các mẫu văn bản được biên soạn sẵn theo tông giọng tương ứng mà không làm gián đoạn trải nghiệm của người dùng.

## Đánh Giá Kết Quả
- **Cá nhân hóa vượt trội**: Tạo ra câu từ thiệp và thư cảm ơn độc đáo, tự nhiên dựa trên tên khách, mối quan hệ và món quà mừng.
- **Tính sẵn sàng 100%**: Cơ chế Fallback giúp ứng dụng luôn hoạt động mượt mà ngay cả khi API bên thứ ba gặp sự cố.
