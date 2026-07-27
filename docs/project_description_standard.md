# InviteMe – Digital Wedding Invitation and Guest Management Platform
## BẢN 1: TÀI LIỆU MÔ TẢ DỰ ÁN (BÁM CHUẨN ĐỒ ÁN CAPSTONE FA26SE080)

> **Mã đề tài**: FA26SE080  
> **Tên tiếng Anh**: InviteMe – Digital Wedding Invitation and Guest Management Platform  
> **Tên tiếng Việt**: InviteMe – Nền tảng thiệp cưới điện tử và quản lý khách mời  
> **Tên viết tắt**: IVM  
> **Giảng viên hướng dẫn (Supervisor)**: Ms. Lê Thị Quỳnh Chi (`chiltq6@fe.edu.vn`)  
> **Thời gian thực hiện**: Năm 2026  
> **Bộ công nghệ cốt lõi**: **.NET 8 (C# Backend), React (Web), React Native (Mobile)**  
> **Phạm vi**: Đồ án Tốt nghiệp Chuyên ngành Kỹ thuật Phần mềm (Software Engineering)  

---

## 1. Bối Cảnh & Thực Trạng (Context & Problem Statement)

Tại Việt Nam, các cặp đôi trẻ ngày càng ưa chuộng việc gửi thiệp cưới online qua các ứng dụng nhắn tin (Zalo, Messenger, Telegram). Tuy nhiên, các giải pháp hiện tại chủ yếu là ảnh tĩnh hoặc file PDF đơn điệu, dẫn đến nhiều thách thức trong công tác tổ chức đám cưới:

1. **Quản lý RSVP hỗn loạn**: Phản hồi của khách mời nằm rải rác trong các tin nhắn chat, dẫn đến việc tổng hợp thủ công dễ sai sót và mất thời gian.
2. **Không dự toán được số lượng mâm tiệc**: Đặt tiệc tại nhà hàng đòi hỏi số lượng khách chính xác. Việc "đoán chừng" gây tốn kém tiền bạc (thừa bàn ăn) hoặc thiếu hụt cỗ/chỗ ngồi cho khách.
3. **Sơ đồ bàn ăn tĩnh**: Việc xếp chỗ trên sổ tay/Excel nhanh chóng bị phá vỡ khi khách thay đổi kế hoạch vào phút chót.
4. **Thất lạc tiền mừng & Lời chúc**: Phong bì truyền thống và sổ mừng giấy dễ bị rơi rớt, thất lạc hoặc khó lưu giữ lâu dài sau tiệc cưới.

---

## 2. Giải Pháp Đề Xuất (Proposed Solutions)

**InviteMe** là giải pháp SaaS centralized, thiết kế theo hướng **Mobile-First**, giải quyết trọn vẹn các vấn đề trên thông qua tự động hóa và trí tuệ nhân tạo:

- **Tạo trang thiệp cưới kéo thả chuyên nghiệp**: Cung cấp bộ mẫu giao diện (Templates) sang trọng xây dựng bằng React với album ảnh, câu chuyện tình yêu (Love Story), sơ đồ đường đi, lịch trình tiệc. Mỗi khách nhận một đường dẫn thiệp cá nhân hóa kèm mã QR riêng biệt.
- **Thu thập RSVP trực tuyến**: Khách truy cập xác nhận khả năng tham dự, số người đi kèm (+1), ghi chú ăn uống (ăn chay, dị ứng). Kết quả đồng bộ thời gian thực về Dashboard quản lý qua SignalR Hub.
- **Sơ đồ bàn ăn Drag-and-Drop thông minh**: Cho phép kéo thả vị trí ngồi của khách trực quan với thư viện React `dnd-kit`, tự động cảnh báo bàn bị quá tải hoặc khách chưa có chỗ.
- **Vận hành đón khách ngày cưới tại sảnh (Day-of Operations)**: Khách xuất trình mã QR Pass Ticket trên điện thoại, nhân viên lễ tân quét QR bằng ứng dụng di động **React Native** trên smartphone để kiểm tra bàn ăn trong `< 1s`; tích hợp sổ mừng cưới điện tử qua VietQR (sandbox).
- **Trợ lý nội dung AI (Gemini LLM Integration)**: Tự động soạn thảo văn bản thiệp cưới và viết thư cảm ơn riêng biệt cho từng khách theo tông giọng tùy chọn (Trang trọng, Thân mật, Hài hước).

---

## 3. Kiến Trúc & Công Nghệ Sử Dụng (.NET 8 + React & React Native)

| Phân Vùng | Công Nghệ Sử Dụng | Vai Trò & Lý Do Lựa Chọn |
| :--- | :--- | :--- |
| **Backend Core Service** | **.NET 8 (ASP.NET Core Web API, C# 12)** | Hiệu năng xử lý cực cao, kiến trúc Clean Architecture/CQRS, tích hợp bảo mật ASP.NET Core Identity & JWT Bearer. |
| **ORM / Data Access** | **Entity Framework Core 8 (EF Core)** | Truy vấn dữ liệu LINQ mạnh mẽ, quản lý Migration tự động, hỗ trợ JSON Column mapping cho PostgreSQL. |
| **Frontend Web Quản Trị & Thiệp** | **React (TypeScript, TailwindCSS, Dnd-Kit)** | Tối ưu hóa UI linh hoạt, phản hồi tương tác mượt mà, hỗ trợ kéo thả xếp bàn ăn mượt mà. |
| **Mobile App Lễ Tân & Scanner** | **React Native (Expo / iOS & Android)** | Lập trình ứng dụng di động đa nền tảng, tích hợp camera quét mã QR tốc độ cao, hỗ trợ làm việc Offline. |
| **Database** | **PostgreSQL 16** | Quản trị dữ liệu quan hệ (Khách, Bàn ăn, Quà mừng) kết hợp JSONB lưu cấu hình template linh hoạt. |
| **Cache & Realtime** | **Redis 7 & ASP.NET Core SignalR** | Cache token truy cập, đồng bộ dữ liệu check-in/RSVP thời gian thực giữa sảnh tiệc và dashboard chủ tiệc. |
| **AI Assistant** | **Google Gemini API (.NET SDK / REST)** | Sinh câu từ thiệp cưới và viết lời cảm ơn cá nhân hóa. |
| **Payment Gateway** | **VietQR / PayOS API (Sandbox)** | Sinh mã QR quét tiền mừng cưới chuyển thẳng vào tài khoản cặp đôi. |
| **DevOps & Hosting** | **Docker, GitHub Actions, Azure / Vercel** | Đóng gói container, tự động hóa quy trình CI/CD build & test. |

---

## 4. Danh Mục Tác Nhân & Phân Hệ Chức Năng (Actors & Functional Modules)

### 4.1 Danh Mục 5 Actors (Theo Hồ Sơ Đăng Ký)
1. **Couple (Host)**: Cô dâu & Chú rể quản lý đám cưới trên React Web/Mobile.
2. **Guest**: Khách mời nhận thiệp và tham dự.
3. **Reception Staff**: Nhân viên lễ tân đón khách ngày cưới tại sảnh dùng App React Native.
4. **Administrator**: Quản trị viên quản lý hệ thống trên React Admin Portal.
5. **AI Assistant**: Trợ lý AI tạo văn bản tự động tích hợp trong .NET Backend.

### 4.2 Các Gói Công Việc (Task Packages)
- **Task Package 1 – Planning & Design**: Phân tích yêu cầu, xây dựng sơ đồ UML (Use Case, Sequence, ERD, Deployment), thiết kế kiến trúc hệ thống .NET & React.
- **Task Package 2 – Core Backend (.NET 8)**: Xây dựng schema cơ sở dữ liệu EF Core, thiết kế RESTful APIs ASP.NET Core, xác thực JWT & Token Engine.
- **Task Package 3 – Invitation Builder (React)**: Phát triển trình dựng thiệp cưới theo mẫu template React, cá nhân hóa link theo token.
- **Task Package 4 – RSVP, Seating & Mobile App**: Xây dựng luồng RSVP SignalR realtime, module kéo thả bàn ăn `dnd-kit`, app React Native quét mã QR check-in sảnh và sổ mừng VietQR.
- **Task Package 5 – Frontend & AI Integration**: Phát triển Console quản trị cho cặp đôi, giao diện mobile cho khách, tích hợp Trợ lý AI Gemini.
- **Task Package 6 – Integration, Testing & Defense**: Đóng gói Docker, kiểm thử End-to-End với Playwright, chuẩn bị kịch bản Demo tương tác trực tiếp hội đồng bảo vệ.

---

## 5. Yêu Cầu Phi Chức Năng (Non-Functional Requirements)

1. **Hiệu năng cao**: Tải trang thiệp trên thiết bị di động `< 1.5s`; chịu tải tối thiểu `500+ concurrent users` trong giờ cao điểm check-in.
2. **Bảo mật & Quyền riêng tư**: Chuỗi tokenized link duy nhất 256-bit entropy SHA-256 không thể đoán mò; phân quyền RBAC bằng JWT Bearer trong .NET.
3. **Tính sẵn sàng**: Đạt độ sẵn sàng `>= 99.5% uptime`, sao lưu cơ sở dữ liệu PostgreSQL hàng ngày.
4. **Giới hạn giao dịch mừng cưới**: Giao dịch quét VietQR được thực hiện trên môi trường Sandbox với cảnh báo rõ ràng.
