# InviteMe Enterprise – Smart Multi-Event Wedding & Guest Experience Platform
## BẢN 2: TÀI LIỆU MÔ TẢ DỰ ÁN MỞ RỘNG (SCALED-UP ENTERPRISE VERSION)

> **Tên thương mại**: InviteMe Enterprise Platform  
> **Định vị sản phẩm**: Nền tảng SaaS Đa sự kiện & Quản trị Tiệc cưới Thông minh Hàng đầu Đông Nam Á  
> **Phiên bản**: 2.5.0-Enterprise  
> **Bộ công nghệ mở rộng**: **.NET 8 Enterprise Microservices (C#), React (Web), React Native (Mobile), SignalR, EF Core**  
> **Phạm vi mở rộng**: Thương mại hóa (Commercialization), Multi-Tenant SaaS, AI Facial Recognition Photobooth, Zalo ZNS / WhatsApp Bot, Tự động hóa Xếp bàn AI.  

---

## 1. Tầm Nhìn & Bối Cảnh Mở Rộng (Scaled-Up Vision & Context)

Ở quy mô thương mại hóa và tiệc cưới cao cấp (Luxury Weddings / Destination Weddings), quy trình đám cưới không chỉ dừng lại ở một buổi tiệc duy nhất mà bao gồm chuỗi **Đa sự kiện (Multi-Events)**: Tiệc dạm ngõ, Lễ gia tiên, Tiệc độc thân (After-party), Tiệc chính (Main Banquet). Các nền tảng thiệp cưới truyền thống bị vỡ trận trước các bài toán quy mô lớn:

1. **Phân mảnh Đa sự kiện**: Khách A chỉ dự Lễ gia tiên, Khách B dự Tiệc chính, Khách C VIP dự cả After-party. Quản lý RSVP thủ công gây nhầm lẫn lịch trình.
2. **Bài toán Xếp bàn Đa điều kiện (Complex Seating Optimization)**: Phải ghép các nhóm khách (Họ nội, Họ ngoại, Bạn đại học, Đồng nghiệp) cùng sở thích, tránh mâu thuẫn, đảm bảo đúng sức chứa bàn ăn và ưu tiên khu vực VIP.
3. **Phân phối Ảnh cưới AI (AI Photobooth & Face Tagging)**: Sau tiệc cưới, hàng nghìn ảnh chuyên nghiệp bị ngâm nhiều tuần. Khách không tìm thấy ảnh có mặt mình.
4. **Quản lý Tài chính & Đối tác (Vendors & Budget Management)**: Cặp đôi và Wedding Planner gặp khó khăn trong việc đối soát chi phí đặt cỗ, trang trí, nhiếp ảnh với doanh thu tiền mừng.

---

## 2. Các Hệ Thống Mở Rộng Đột Phá (Enterprise Scaled-Up Modules)

### 2.1 Hệ Thống Quản Lý Đa Sự Kiện & Phân Nhóm VIP (Multi-Event & VIP Engine)
- Hỗ trợ tạo chuỗi sự kiện con trong 1 đám cưới (`Sub-Events`).
- Phân quyền thiệp: Khách chỉ thấy lịch trình và bản đồ các sự kiện mà mình được mời.
- Luồng RSVP VIP: Nhượng quyền người đại diện (Delegate RSVP) cho các Trưởng họ hoặc Trợ lý gia đình.

### 2.2 Thuật Toán Xếp Bàn Tự Động AI (AI Constraint Auto-Seating Solver)
- Ứng dụng thuật toán **Tối ưu hóa ràng buộc (Constraint Satisfaction Problem - CSP / Graph Clustering)** tích hợp trong .NET Microservice.
- Tự động gợi ý sơ đồ bàn ăn tối ưu dựa trên: Mối quan hệ gia đình, Nhóm tuổi, Sở thích ăn uống và Cấp độ VIP.

### 2.3 Photobooth AI & Nhận Diện Khuôn Mặt (AI Face Recognition & Live Wall)
- Khách tải ảnh Selfie khi xác nhận RSVP.
- Hệ thống AI Vision tự động quét ảnh nhiếp ảnh gia tải lên, nhận diện khuôn mặt và tự động gửi album ảnh riêng cho từng khách qua Zalo/WhatsApp sau đám cưới.
- Màn hình Live Photo Wall trình chiếu ảnh khách quét QR tại sảnh tiệc thời gian thực kết nối SignalR Hub.

### 2.4 Multichannel Notification Hub (Zalo ZNS, WhatsApp, SMS OTP, Email)
- Tự động hóa gửi thiệp và nhắc nhở RSVP qua Zalo ZNS (Zalo Notification Service) và WhatsApp Business API.
- Tự động gửi SMS Mã QR Pass Ticket 2 tiếng trước giờ tiệc cưới.

### 2.5 Quản Trị Ngân Sách & Đối Tác (Vendor & Financial Expense Ledger)
- Sổ thu chi đám cưới toàn diện: Quản lý hợp đồng nhà hàng, tiền cọc nhiếp ảnh, chi phí trang trí đối soát tự động với Sổ mừng VietQR.
- Cấp tài khoản truy cập hạn chế cho **Wedding Planner** và **Nhà hàng/Catering**.

---

## 3. Kiến Trúc Hạ Tầng Quy Mô Lớn (Scaled-Up .NET & React Infrastructure)

| Phân Vùng | Công Nghệ Mở Rộng | Vai Trò & Tính Năng Enterprise |
| :--- | :--- | :--- |
| **Frontend Web & Dashboard** | **React (React 18, TypeScript, TailwindCSS, Canvas API)** | Giao diện quản trị hiện đại, kéo thả sơ đồ bàn ăn tốc độ cao. |
| **Mobile Application** | **React Native (iOS & Android App / Expo)** | App di động cho Lễ tân quét QR check-inOffline mode và App Console cho cặp đôi. |
| **Backend Microservices** | **.NET 8 Enterprise Microservices (ASP.NET Core Web API, C#)** | Phân tách dịch vụ: `Auth-Service`, `RSVP-Service`, `Seating-AI-Service`, `Media-Vision-Service`, `Payment-Service`. |
| **Realtime Messaging** | **ASP.NET Core SignalR + Redis Backplane** | Truyền tin hai chiều tức thì giữa hàng ngàn app React Native và Web React. |
| **Event Streaming & Message Queue** | **RabbitMQ / Apache Kafka** | Xử lý hàng nghìn sự kiện check-in và tin nhắn Zalo/SMS đồng thời không gây nghẽn API. |
| **Database & Search** | **PostgreSQL 16 (EF Core), Redis Enterprise, Qdrant / Milvus (Vector DB)** | Tìm kiếm khuôn mặt vector AI cực nhanh cho Photobooth. |
| **AI & Computer Vision** | **Google Gemini 1.5 Pro, OpenCV / InsightFace Python Microservice** | Nhận diện khuôn mặt khách và sinh thiệp/thư cảm ơn đa ngôn ngữ (Việt, Anh, Nhật, Hàn). |
| **Payment & ERP Integration** | **VietQR, PayOS, Stripe, PayPal, VNPay** | Hỗ trợ khách quốc tế mừng tiền qua Stripe/Credit Card và khách Việt qua VietQR. |
| **Cloud & Security** | **Kubernetes (EKS/AKS), Cloudflare WAF, Vault, HashiCorp, TLS 1.3** | Đạt chuẩn bảo mật dữ liệu GDPR & ISO 27001 cho đám cưới VIP/Chính khách. |

---

## 4. Danh Mục Tác Nhân & Mô Hình Phân Quyền Mở Rộng (Scaled-Up Actors & RBAC)

Hệ thống mở rộng định nghĩa **8 Tác nhân (Actors)** hoạt động trong hệ thống SaaS đa người dùng:

1. **Couple (Host)**: Cô dâu & Chú rể - Chủ đám cưới.
2. **Wedding Guest (Khách mời)**: Khách dự thiệp (bao gồm Khách VIP, Khách Quốc tế).
3. **Reception Staff (Lễ tân tiệc)**: Nhân viên quét QR & xếp bàn sảnh tiệc qua App React Native.
4. **Wedding Planner (Đơn vị tổ chức tiệc)**: Điều phối viên điều hành nhiều đám cưới cùng lúc trên React Web Console.
5. **Vendor Partner (Đối tác Nhà hàng/Catering/Nhiếp ảnh)**: Xem số suất ăn, thực đơn ăn chay, cập nhật ảnh sự kiện.
6. **Platform Super Admin (Quản trị viên SaaS)**: Quản lý thuê bao (Subscription Tenants), đối soát doanh thu hệ thống.
7. **AI & Vision Assistant (Hệ thống AI)**: Module AI nhận diện khuôn mặt & sinh nội dung tích hợp trong .NET Service.
8. **Notification Bot System (Zalo/WhatsApp Gateway)**: Tác nhân gửi tin nhắn đa kênh tự động.

---

## 5. Yêu Cầu Phi Chức Năng Enterprise (Enterprise NFRs)

1. **Khả năng mở rộng (High Scalability)**: .NET 8 Backend chịu tải `10,000+ concurrent check-in users` cùng lúc cho các đại tiệc cưới 2.000 khách.
2. **Tốc độ xử lý AI Vision**: Nhận diện và tự động phân loại khuôn mặt khách trong `< 2 giây` cho mỗi bức ảnh.
3. **Độ trễ Check-in App React Native Offline**: Xác thực mã QR và hiển thị vị trí bàn ăn trong `< 100ms` ngay cả khi sảnh tiệc bị mất kết nối Internet.
4. **Bảo mật dữ liệu cá nhân (GDPR)**: Tự động mã hóa ảnh selfie và thông tin khách; cho phép khách yêu cầu xóa dữ liệu khuôn mặt sau tiệc.
