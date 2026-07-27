# InviteMe – Nền Tảng Thiệp Cưới Điện Tử & Quản Lý Khách Mời Đám Cưới
## Đặc Tả Yêu Cầu Phần Mềm (Software Requirements Specification - SRS) & Tổng Quan Hệ Thống

> **Tên dự án**: InviteMe (Nền tảng thiệp cưới điện tử & Quản lý khách mời đám cưới)  
> **Tên viết tắt**: IVM  
> **Mã số đề tài**: FA26SE080  
> **Giảng viên hướng dẫn**: Ms. Lê Thị Quỳnh Chi (`chiltq6@fe.edu.vn`)  
> **Phiên bản tài liệu**: 1.0.0  
> **Thời gian phát hành dự kiến**: Q3/2026  

---

## 1. Tóm Tắt Tổng Quan & Tuyên Bố Bài Toán (Executive Summary & Problem Statement)

### 1.1 Bối Cảnh & Thực Trạng
Tại Việt Nam, việc gửi thiệp cưới điện tử qua các ứng dụng nhắn tin tức thời (Zalo, Messenger, Telegram) đang dần bổ sung hoặc thay thế thiệp giấy truyền thống. Tuy nhiên, các giải pháp hiện nay phụ thuộc nhiều vào ảnh tĩnh, file PDF hoặc các form web đơn điệu. Các giải pháp này gây ra những thách thức vận hành lớn cho các cặp đôi và gia đình:
- **Theo dõi RSVP không có cấu trúc**: Phản hồi của khách nằm rải rác trong nhiều tin nhắn chat, khiến việc tổng hợp thủ công dễ sai sót và hỗn loạn.
- **Không dự toán được số lượng mâm tiệc**: Đặt tiệc tại nhà hàng đòi hỏi số lượng khách chính xác. Việc ước tính cảm tính dẫn đến tốn kém chi phí (trả tiền cho bàn trống) hoặc thiếu hụt cỗ/chỗ ngồi cho khách.
- **Sơ đồ bàn ăn tĩnh**: Việc xếp chỗ trên bảng tính Excel hoặc sổ tay bị phá vỡ khi khách thay đổi khả năng tham dự vào phút chót.
- **Thất lạc tiền mừng & Sổ lời chúc**: Phong bì tiền mặt và sổ mừng giấy dễ bị thất lạc, rơi rớt hoặc khó lưu giữ sau đám cưới.

### 1.2 Giải Pháp Đề Xuất (InviteMe)
**InviteMe** là nền tảng SaaS tập trung, thiết kế ưu tiên thiết bị di động (Mobile-First), chuyển đổi quy trình quản lý khách mời đám cưới thông qua tự động hóa, phân tích thời gian thực, xếp bàn linh hoạt, check-in đón khách tại sảnh và hỗ trợ giao tiếp cá nhân hóa bằng AI.

Các điểm nổi bật của InviteMe bao gồm:
1. **Trình dựng thiệp cưới web động**: Bộ template tùy chỉnh với album ảnh, dòng thời gian câu chuyện tình yêu, bản đồ vị trí tương tác và liên kết/mã QR cá nhân hóa cho từng khách.
2. **Động cơ RSVP tương tác**: Liên kết cá nhân chứa token an toàn cho từng khách, hỗ trợ đi kèm (+1), ghi chú ăn uống và tự động đồng bộ về dashboard của cặp đôi.
3. **Sơ đồ bàn ăn Drag-and-Drop thông minh**: Đồng bộ với RSVP thời gian thực để cảnh báo khách chưa có chỗ hoặc bàn ăn bị quá tải.
4. **Vận hành ngày cưới tại sảnh**: Quét mã QR tại sảnh tiệc bằng App mobile React Native, tra cứu bàn ăn tức thì, quản lý khách vãng lai và sổ mừng cưới điện tử qua VietQR/PayOS.
5. **Trợ lý nội dung AI**: Trình tạo văn bản thiệp cưới và thư cảm ơn cá nhân hóa dựa trên AI theo các tông giọng trang trọng, thân mật hoặc hài hước.

---

## 2. Kiến Trúc Hệ Thống & Công Nghệ Sử Dụng (.NET 8 + React & React Native Stack)

| Tầng Hệ Thống | Công Nghệ Sử Dụng | Lý Do Lựa Chọn |
| :--- | :--- | :--- |
| **Backend API Service** | **.NET 8 (ASP.NET Core Web API, C# 12)** | Hiệu năng xử lý cực cao, kiến trúc Clean Architecture/CQRS, tích hợp bảo mật ASP.NET Core Identity & JWT Bearer. |
| **ORM / Data Access** | **Entity Framework Core 8 (EF Core)** | Truy vấn dữ liệu LINQ mạnh mẽ, quản lý Migration tự động, hỗ trợ JSON Column mapping cho PostgreSQL. |
| **Frontend Web Quản Trị & Thiệp** | **React (React 18, TypeScript, TailwindCSS, Dnd-Kit)** | Tối ưu hóa UI linh hoạt, phản hồi tương tác mượt mà, hỗ trợ kéo thả xếp bàn ăn mượt mà. |
| **Mobile App Lễ Tân & Scanner** | **React Native (Expo / iOS & Android)** | Lập trình ứng dụng di động đa nền tảng, tích hợp camera quét mã QR tốc độ cao, hỗ trợ làm việc Offline. |
| **Cơ Sở Dữ Liệu** | **PostgreSQL 16** | Đảm bảo tính toàn vẹn dữ liệu quan hệ, hỗ trợ JSONB lưu cấu hình template động. |
| **Bộ Nhớ Đệm & Realtime** | **Redis 7 & ASP.NET Core SignalR** | SignalR Hub truyền tin tức thì hai chiều (Bi-directional WebSockets) giữa điện thoại lễ tân và web chủ tiệc. |
| **Tích Hợp AI** | **Google Gemini API (.NET SDK / REST)** | Sinh tự động câu từ thiệp cưới và viết lời cảm ơn cá nhân hóa. |
| **Cổng Thanh Toán Mừng Cưới** | **VietQR / PayOS API** | Sinh mã QR động chuyển tiền mừng cưới và nhận callback tự động. |
| **DevOps & Hosting** | **Docker, GitHub Actions, Azure / Vercel** | Tự động hóa quy trình CI/CD, đóng gói container isolated staging. |

---

## 3. Danh Mục Tác Nhân & Phân Quyền Hệ Thống

| Tác Nhân (Role) | Mô Tả Vai Trò | Quyền Truy Cập & Năng Lực Cốt Lõi |
| :--- | :--- | :--- |
| **Cô dâu & Chú rể (Host)** | Cặp đôi sở hữu và quản lý đám cưới của mình. | Tạo trang thiệp trên React Web/Mobile App, nhập danh sách khách, sinh link/QR cá nhân hóa, xếp sơ đồ bàn ăn, xem sổ mừng, tạo lời cảm ơn bằng AI. |
| **Khách mời (Guest)** | Bạn bè, họ hàng, đồng nghiệp được mời. | Mở link thiệp cá nhân hóa trên Mobile Web, gửi phản hồi RSVP, xem bản đồ/lịch trình, check-in bằng mã QR tại sảnh, mừng tiền VietQR & viết lời chúc. |
| **Lễ tân sảnh tiệc (Staff)** | Nhân viên hỗ trợ tại nhà hàng ngày cưới. | Quét mã QR Pass Ticket của khách bằng ứng dụng di động React Native, tra cứu số bàn ăn, đăng ký khách vãng lai (walk-in). |
| **Quản trị viên (Admin)** | Người vận hành nền tảng InviteMe. | Quản lý tài khoản, các gói cước subscription, danh mục mẫu thiệp, kiểm duyệt nội dung và xem báo cáo analytics toàn hệ thống trên React Admin Portal. |
| **Trợ lý AI (AI Assistant)** | Module hệ thống tự động trong .NET Backend. | Tự động sinh văn bản thiệp cưới và lời cảm ơn cá nhân hóa dựa trên văn phong và mối quan hệ. |

---

## 4. Yêu Cầu Chức Năng Chi Tiết (Detailed Functional Requirements)

### 4.1 Phân Hệ 1: Thiết Kế & Tùy Biến Thiệp Cưới
- **YCCN-1.1**: Host có thể chọn từ thư viện mẫu thiệp cưới web (Cổ điển, Hiện đại, Tối giản, Phá cách).
- **YCCN-1.2**: Host có thể chỉnh sửa các thành phần: Banner Hero, Bio Dâu Rể, Dòng thời gian Love Story, Lịch trình tiệc, Album ảnh và Bản đồ vị trí.
- **YCCN-1.3**: Hệ thống sinh trang web phản hồi công khai cho từng đám cưới đã xuất bản.

### 4.2 Phân Hệ 2: Quản Lý Khách Mời & Động Cơ Link Tokenized
- **YCCN-2.1**: Host có thể nhập danh sách khách mời từ file Excel/CSV (Họ tên, SĐT, Email, Nhóm khách).
- **YCCN-2.2**: ASP.NET Core Backend tự động sinh đường dẫn cá nhân hóa chứa token bảo mật SHA-256 và mã QR riêng cho từng khách.
- **YCCN-2.3**: Khi mở link cá nhân, hệ thống tự động hiển thị đúng tên khách và giới hạn người đi kèm (+1).

### 4.3 Phân Hệ 3: Động Cơ RSVP & Dashboard Thống Kê Realtime
- **YCCN-3.1**: Khách mời có thể xác nhận khả năng tham dự (Tham dự / Không tham dự / Chưa rõ), số người đi kèm và ghi chú ăn uống.
- **YCCN-3.2**: Host theo dõi phản hồi RSVP thời gian thực với biểu đồ thống kê theo nhóm khách và tổng số mâm tiệc qua SignalR Hub.
- **YCCN-3.3**: Tự động gửi thông báo nhắc nhở qua Zalo/SMS/Email cho những khách chưa RSVP khi gần tới hạn chót.

### 4.4 Phân Hệ 4: Trình Dựng Sơ Đồ Bàn Ăn Kéo Thả (Drag-and-Drop)
- **YCCN-4.1**: Host có thể thiết lập mặt bằng sảnh tiệc: loại bàn (bàn tròn, bàn dài), sức chứa từng bàn, vị trí sân khấu và tên bàn.
- **YCCN-4.2**: Giao diện React Kéo thả trực quan (`dnd-kit`) đồng bộ trực tiếp danh sách khách đã RSVP vào từng ghế ăn.
- **YCCN-4.3**: Hệ thống cảnh báo tự động khi bàn bị quá tải ghế hoặc có khách dị ứng món ăn.

### 4.5 Phân Hệ 5: Vận Hành Đón Khách Tại Sảnh & Sổ Mừng Điện Tử
- **YCCN-5.1**: Khách nhận được vé QR Pass Ticket điện tử sau khi xác nhận tham dự.
- **YCCN-5.2**: Lễ tân sử dụng ứng dụng di động React Native quét mã QR của khách để hoàn tất check-in tức thì và hiển thị số bàn ăn.
- **YCCN-5.3**: Module sổ mừng cưới điện tử cho phép khách quét mã VietQR/PayOS chuyển tiền mừng và viết lời chúc vào sổ mừng riêng của Host.
- **YCCN-5.4**: Tiếp nhận và xếp chỗ nhanh cho khách vãng lai hoặc khách phát sinh tại sảnh tiệc.

### 4.6 Phân Hệ 6: Trợ Lý Nội Dung AI (Tích Hợp LLM)
- **YCCN-6.1**: Trợ lý văn bản sinh câu từ thiệp cưới dựa trên tông giọng chọn trước (Trang trọng, Ấm áp, Hài hước, Truyền thống).
- **YCCN-6.2**: Trình tạo thư cảm ơn cá nhân hóa sau đám cưới dựa trên trạng thái tham dự và quà mừng của từng khách.

---

## 5. Yêu Cầu Phi Chức Năng (Non-Functional Requirements)

### 5.1 Hiệu Năng & Khả Năng Mở Rộng
- **NFR-1**: Trang thiệp cưới phải tải dưới `1.5 giây` trên mạng di động 3G/4G.
- **NFR-2**: ASP.NET Core Backend phải chịu tải tới `500+ concurrent users` trong giờ cao điểm check-in sảnh tiệc mà không làm giảm hiệu năng.
- **NFR-3**: Độ trễ truyền tin nhắn SignalR WebSocket check-in từ app React Native của lễ tân về dashboard chủ tiệc `< 300ms`.

### 5.2 Bảo Mật & Quyền Riêng Tư
- **NFR-4**: Toàn bộ giao tiếp HTTP phải thực thi mã hóa TLS 1.3 (HTTPS).
- **NFR-5**: Token thiệp cưới phải không thể đoán mò (chuỗi SHA-256 entropy 256-bit) để ngăn chặn truy cập trái phép.
- **NFR-6**: Dữ liệu tài chính sổ mừng trong môi trường Sandbox phải phân lập hoàn toàn; giao dịch thực tế diễn ra trực tiếp từ app ngân hàng của khách tới tài khoản Host qua VietQR.

### 5.3 Độ Tin Cậy & Tính Sẵn Sàng
- **NFR-7**: Mục tiêu độ sẵn sàng hệ thống là `99.5% uptime`.
- **NFR-8**: Tự động sao lưu cơ sở dữ liệu PostgreSQL hàng ngày với thời gian khôi phục Point-in-time recovery (PITR 30 ngày).
