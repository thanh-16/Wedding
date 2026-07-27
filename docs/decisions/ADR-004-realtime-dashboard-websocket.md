# ADR-004: Kiến Trúc Truyền Tin Realtime Hai Chiều (ASP.NET Core SignalR & Redis Backplane)

## Trạng Thái
**Đã chấp nhận (Accepted)**

## Ngày Lập
27/07/2026

## Bối Cảnh
Trong ngày cưới tại nhà hàng, khi nhân viên lễ tân quét mã QR của khách bằng app React Native ở cửa sảnh tiệc, thông tin check-in và số bàn ăn phải lập tức cập nhật lên Dashboard React Web của cặp đôi mà không cần thao tác tải lại trang (F5). Đồng thời, trong giai đoạn gửi thiệp, các phản hồi RSVP của khách cũng cần nhảy số đếm tức thì trên giao diện quản trị.

Việc sử dụng phương pháp HTTP Polling liên tục (gửi request hỏi server mỗi 2 giây) gây lãng phí băng thông server và tạo độ trễ lớn.

## Quyết Định
Chúng tôi quyết định triển khai **Kiến trúc Truyền tin Realtime hai chiều (Bi-directional Realtime Architecture)** dựa trên **ASP.NET Core SignalR**:
- **Giao thức**: Sử dụng **ASP.NET Core SignalR Hub** trên nền giao thức WebSockets (kèm tự động fallback xuống Long Polling/Server-Sent Events khi mạng yếu).
- **SignalR Redis Backplane**: Tích hợp **Redis 7** làm Redis Backplane phân phối các sự kiện SignalR giữa nhiều node server .NET Backend.
- **Client Libraries**:
  - Web Client: `@microsoft/signalr` trên ứng dụng React Web.
  - Mobile Client: `@microsoft/signalr` tích hợp trong ứng dụng di động React Native.
- **Luồng xử lý**: Khi sự kiện Check-in hoặc RSVP thành công, .NET Controller gọi `IHubContext<WeddingHub>` phát sự kiện tới nhóm Client ➔ SignalR Hub đẩy tin nhắn tới thiết bị ➔ Web Dashboard React tự động re-render dữ liệu mới dưới `< 300ms`.

## Đánh Giá Kết Quả
- **Tốc độ cực nhanh**: Độ trễ cập nhật dữ liệu check-in giữa app React Native của lễ tân và màn hình cặp đôi `< 300ms`.
- **Hỗ trợ di động xuất sắc**: SignalR tương thích hoàn hảo với React Native trên iOS & Android.
- **Dễ mở rộng**: Redis Backplane giúp mở rộng chiều ngang (Horizontal Scaling) nhiều node .NET Web API mà không làm mất kết nối SignalR Hub.
