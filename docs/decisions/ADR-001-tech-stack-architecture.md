# ADR-001: Quyết Định Lựa Chọn Công Nghệ (Spring Boot 3.x, Next.js 14, PostgreSQL 16, Redis 7)

## Trạng Thái
**Đã chấp nhận (Accepted)**

## Ngày Lập
27/07/2026

## Bối Cảnh
Hệ thống InviteMe đòi hỏi một kiến trúc mạnh mẽ, linh hoạt và có khả năng mở rộng để đáp ứng 2 loại tải làm việc khác nhau:
1. **Tải phía Khách mời (Guest-Facing)**: Các trang thiệp cưới điện tử di động phải tải tức thì (< 1.5 giây) trên mạng 3G/4G chập chờn khi gửi thiệp đồng loạt.
2. **Tải phía Quản trị & Lễ tân (Host & Staff Administration)**: Các console quản trị thời gian thực với tính năng kéo thả sơ đồ bàn ăn, thống kê RSVP live và quét mã QR check-in tốc độ cao tại sảnh tiệc.

Bộ công nghệ phải đảm bảo sự phân tách rõ ràng giữa các domain, hiệu suất phát triển cao, bảo mật thông tin khách mời và dễ dàng triển khai CI/CD.

## Quyết Định
Chúng tôi quyết định lựa chọn mô hình **Polyglot Monolith/Micro-Frontend**:
- **Backend Core Service**: Java 21 với **Spring Boot 3.x**
- **Frontend Web/Mobile**: TypeScript với **Next.js 14 (App Router)**
- **Cơ sở dữ liệu chính**: **PostgreSQL 16**
- **Bộ nhớ đệm & Realtime Broker**: **Redis 7**

## Các Phương Án Đã Xem Xét

### Phương án 1: Node.js (Express/NestJS) cho Backend
- **Ưu điểm**: Sử dụng 1 ngôn ngữ duy nhất (TypeScript) cho cả frontend và backend.
- **Nhược điểm**: Thiếu hệ sinh thái bảo mật enterprise mạnh mẽ sẵn có như Spring Security và Spring Data JPA. Mô hình xử lý luồng đơn (Single thread) cần thận trọng khi xử lý sinh QR code và xuất báo cáo PDF nặng.
- **Bị loại bỏ**: Spring Boot mang lại cấu trúc kiến trúc lâu dài vượt trội, tính ổn định đa luồng và các primitive bảo mật chặt chẽ.

### Phương án 2: Ruby on Rails / Django Monolith
- **Ưu điểm**: Phát triển mẫu thử nhanh với render HTML phía server.
- **Nhược điểm**: Hiệu năng kém cho các tính năng kéo thả tương tác cao như sơ đồ bàn ăn; tiêu tốn tài nguyên server lớn dưới lượng truy cập di động đồng thời.
- **Bị loại bỏ**: Thiếu tính phản hồi mượt mà cho các micro-interaction trên giao diện di động.

### Phương án 3: MongoDB (Document Database)
- **Ưu điểm**: Schema linh hoạt lưu cấu hình widget thiệp cưới đa dạng.
- **Nhược điểm**: Các thực thể cốt lõi (Khách mời, Bàn ăn, Ghế ngồi, Tiền mừng) có mối quan hệ ràng buộc chặt chẽ. Việc đảm bảo tính toàn vẹn giao dịch (ACID) đòi hỏi phải viết thủ công logic join phía client.
- **Bị loại bỏ**: PostgreSQL hỗ trợ sẵn kiểu dữ liệu `JSONB` cho cấu hình thiệp động trong khi vẫn duy trì toàn vẹn dữ liệu quan hệ cho bàn ăn và RSVP.

## Hậu Quả & Đánh Giá

### Kết quả Tích cực
- **Type Safety**: An toàn kiểu dữ liệu end-to-end giữa DTO API và React Components.
- **Tải trang sub-second**: Server-Side Rendering (SSR) của Next.js render HTML sẵn cho link thiệp, đạt tốc độ tải dưới 1.5 giây.
- **Khả năng chịu tải**: Redis xử lý truy vấn token tần suất cao và tin nhắn WebSocket pub/sub mà không làm áp lực lên PostgreSQL.
- **Bảo mật**: Spring Security thực thi chặt chẽ Phân quyền theo vai trò (RBAC) và JWT token.

### Đánh đổi / Hạn chế
- **Yêu cầu đa ngôn ngữ lập trình**: Đội ngũ phát triển cần thành thạo cả Java (Spring Boot) và TypeScript/React (Next.js).
- **Môi trường triển khai**: Cần vận hành 2 môi trường container riêng biệt (JVM container cho backend và Node.js container/Vercel cho frontend).
