# ADR-001: Quyết Định Lựa Chọn Công Nghệ (.NET 8 C#, React, React Native, EF Core, Redis 7)

## Trạng Thái
**Đã chấp nhận (Accepted)**

## Ngày Lập
27/07/2026

## Bối Cảnh
Hệ thống InviteMe đòi hỏi một kiến trúc mạnh mẽ, linh hoạt và có khả năng mở rộng để đáp ứng 2 loại tải làm việc khác nhau:
1. **Tải phía Khách mời & Chủ tiệc (Guest & Host Web)**: Các trang thiệp cưới điện tử di động và console quản trị kéo thả xếp bàn ăn bằng **React Web App** phải phản hồi mượt mà, tải nhanh (< 1.5 giây).
2. **Tải phía Lễ tân Sảnh tiệc (Staff Mobile Scanner)**: Ứng dụng di động quét mã QR trên smartphone cho nhân viên đón khách sử dụng **React Native (iOS & Android)** hỗ trợ làm việc Offline tại sảnh tiệc.
3. **Tầng Backend Trung Tâm**: Cần một hệ thống API ổn định, hiệu năng cao, bảo mật chặt chẽ để phục vụ hàng ngàn kết nối đồng thời.

## Quyết Định
Chúng tôi quyết định lựa chọn bộ công nghệ cốt lõi:
- **Backend API Service**: **.NET 8 (ASP.NET Core Web API, C# 12)**
- **ORM / Data Access**: **Entity Framework Core 8 (EF Core)**
- **Frontend Web Quản Trị & Thiệp**: **React (TypeScript, TailwindCSS, Dnd-Kit)**
- **Mobile App Lễ Tân Scanner**: **React Native (Expo / Cross-platform iOS & Android)**
- **Cơ sở dữ liệu chính**: **PostgreSQL 16**
- **Bộ nhớ đệm & Realtime Hub**: **Redis 7 & ASP.NET Core SignalR**

## Các Phương Án Đã Xem Xét

### Phương án 1: Java (Spring Boot 3) cho Backend
- **Ưu điểm**: Hệ sinh thái enterprise lâu đời.
- **Nhược điểm**: Tốc độ khởi động chậm hơn so với .NET 8, tốn nhiều bộ nhớ RAM container hơn và cú pháp verbose hơn C# 12.
- **Bị loại bỏ**: .NET 8 mang lại hiệu năng cao hơn (High Performance Async I/O benchmarks), cú pháp C# hiện đại và sự tích hợp hoàn hảo với SignalR Hub.

### Phương án 2: Node.js (Express / NestJS)
- **Ưu điểm**: Đơn ngôn ngữ JavaScript/TypeScript từ web tới backend.
- **Nhược điểm**: Xử lý đa luồng (Multi-threading) kém hơn .NET C#, dễ gặp sự cố nghẽn Event Loop khi xử lý các tác vụ nén ảnh QR và tính toán sơ đồ bàn ăn phức tạp.
- **Bị loại bỏ**: .NET 8 mang lại kiến trúc Clean Architecture vững chắc cho mảng enterprise.

## Hậu Quả & Đánh Giá

### Kết quả Tích cực
- **Tốc độ xử lý đỉnh cao**: ASP.NET Core Web API .NET 8 là một trong những web framework có tốc độ xử lý nhanh nhất thế giới.
- **Phát triển di động nhanh chóng với React Native**: Viết 1 lần chạy trên cả iPhone và điện thoại Android cho nhân viên lễ tân tại nhà hàng.
- **Đồng bộ Realtime mạnh mẽ**: ASP.NET Core SignalR tích hợp sẵn hỗ trợ fallback từ WebSocket tới Server-Sent Events tự động.
- **Bảo mật**: Tích hợp sẵn ASP.NET Core Identity & JWT Bearer Authentication.
