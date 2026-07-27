# InviteMe – Bảng So Sánh Bản Standard vs Bản Scaled-Up Enterprise

> **Mục đích**: So sánh trực quan giữa phiên bản cốt lõi (Capstone Standard) và phiên bản mở rộng (Enterprise Scaled-Up), làm rõ những gì đã được thêm mới, nâng cấp hoặc thay đổi trong từng khía cạnh: Tác nhân, Use Case, Công nghệ và Hạ tầng.

---

## 1. So Sánh Tổng Quan Nhanh (Quick Comparison)

| Tiêu chí | 📘 Bản 1: Standard Capstone | 🚀 Bản 2: Scaled-Up Enterprise |
| :--- | :--- | :--- |
| **Phạm vi** | 1 đám cưới duy nhất | Đa đám cưới, đa sự kiện con (Multi-Event) |
| **Mô hình kinh doanh** | Ứng dụng Capstone đồ án | SaaS Multi-Tenant thương mại hóa |
| **Số lượng khách hỗ trợ** | 100–500 khách / tiệc | 2.000+ khách / tiệc, chịu tải 10K concurrent |
| **Số Actors** | **5** Tác nhân | **8** Tác nhân (+3 mới) |
| **Số Use Cases** | **17** Use Cases | **25** Use Cases (+8 mới) |
| **Số Phân Hệ (Modules)** | 6 Modules | 7 Modules (+1 mới) |

---

## 2. So Sánh Tác Nhân (Actor Comparison)

### 2.1 Tác Nhân Giữ Nguyên (Có Trong Cả 2 Bản)

| Mã | Tên Actor | Vai trò Standard | Thay đổi / Nâng cấp trong Scaled-Up |
| :--- | :--- | :--- | :--- |
| ACT-01 | **Couple (Host)** | Quản lý 1 đám cưới, thiệp, RSVP, xếp bàn, sổ mừng. | ➕ Quản lý chuỗi đa sự kiện, phê duyệt sơ đồ AI, xem sổ thu chi ngân sách. |
| ACT-02 | **Wedding Guest** | Mở thiệp, RSVP, check-in QR, mừng VietQR. | ➕ Nhận thiệp đa ngôn ngữ, RSVP đa sự kiện con, gửi ảnh Selfie cho AI, mừng tiền đa tiền tệ (VietQR + Stripe). |
| ACT-03 | **Reception Staff** | Quét QR App React Native, tra bàn, tiếp khách vãng lai. | ➕ App React Native hỗ trợ **Offline mode** (SQLite local), in thẻ tên Thermal Printer tại sảnh. |

### 2.2 Tác Nhân Được Đổi Tên / Nâng Cấp

| Mã Standard | Tên Standard | Mã Scaled-Up | Tên Scaled-Up | Sự Khác Biệt |
| :--- | :--- | :--- | :--- | :--- |
| ACT-04 | **Administrator** | ACT-06 | **Platform Super Admin** | Nâng cấp từ quản lý đơn giản lên **Quản trị SaaS Multi-Tenant**: quản lý gói thuê bao, cấu hình API Keys, giám sát hạ tầng Kafka. |
| ACT-05 | **AI Assistant** | ACT-07 | **AI & Vision Assistant** | Nâng cấp từ chỉ sinh văn bản lên **AI thị giác**: nhận diện khuôn mặt Photobooth, thuật toán xếp bàn tự động CSP/Graph Clustering. |

### 2.3 Tác Nhân Hoàn Toàn Mới (Chỉ Có Trong Scaled-Up)

| Mã | Tên Actor | Vai Trò | Lý Do Thêm Mới |
| :--- | :--- | :--- | :--- |
| 🆕 ACT-04 | **Wedding Planner** | Điều phối viên tổ chức tiệc chuyên nghiệp. | Đám cưới quy mô lớn luôn có Wedding Planner quản lý nhiều sự kiện, điều phối ngân sách và nhà thầu. |
| 🆕 ACT-05 | **Vendor Partner** | Đối tác Nhà hàng / Catering / Nhiếp ảnh / Trang trí. | Đối tác cần truy cập hệ thống xem báo cáo mâm tiệc thực tế, thực đơn ăn chay/kiêng để chuẩn bị chính xác. |
| 🆕 ACT-08 | **Notification Bot Gateway** | Cổng tự động gửi tin nhắn đa kênh Zalo ZNS / WhatsApp / SMS OTP. | Tự động hóa toàn bộ luồng gửi thiệp và nhắc RSVP thay vì gửi link thủ công trên chat. |

---

## 3. So Sánh Use Case (Use Case Comparison)

### 3.1 Use Cases Cốt Lõi Standard và Phần Tương Ứng Trong Scaled-Up

| Standard UC | Tên UC Standard | Scaled-Up UC tương ứng | Thay đổi / Nâng cấp trong Scaled-Up |
| :--- | :--- | :--- | :--- |
| UC-01 | Chọn & Tùy Biến Mẫu Thiệp | UC-02 | ➕ Thêm hỗ trợ **đa ngôn ngữ** (Việt, Anh, Nhật, Hàn) cho khách quốc tế. |
| UC-02 | Xuất Bản Trang Thiệp Cưới | UC-01 | ➕ Nâng cấp thành quản lý **chuỗi đa sự kiện con** (Dạm ngõ, Lễ gia tiên, Tiệc chính, After-party). |
| UC-03 | Nhập Danh Sách Khách từ Excel | *(Tích hợp trong UC-03)* | ➕ Thêm **Phân quyền khách theo nhóm VIP**: khách nào thấy sự kiện nào. |
| UC-04 | Sinh Link Token & QR Pass Ticket | *(Giữ nguyên cốt lõi)* | Không đổi. |
| UC-05 | Mở Thiệp Cá Nhân Phía Khách | *(Tích hợp trong UC-04)* | ➕ RSVP đa sự kiện & ủy quyền cho Trưởng họ (Delegate RSVP). |
| UC-06 | Phản Hồi RSVP & Người Đi Kèm | UC-04 | ➕ Thêm upload ảnh Selfie cho AI Face Tagging (UC-06 mới). |
| UC-07 | Dashboard RSVP Live | *(Giữ nguyên cốt lõi)* | Không đổi – đã có sẵn SignalR Hub. |
| UC-08 | Gửi Nhắc Nhở RSVP | UC-05, UC-07 | ➕ Nâng cấp: Gửi qua **Zalo ZNS / WhatsApp Bot / SMS OTP** thay vì chỉ email. |
| UC-09 | Thiết Lập Sơ Đồ Bàn Ăn | UC-08 | ➕ Nâng cấp: Thêm **Thiết lập ràng buộc (Constraints)** cho thuật toán AI xếp bàn. |
| UC-10 | Kéo Thả Xếp Ghế Cho Khách | UC-09, UC-10 | ➕ Nâng cấp: Thêm **Giải thuật AI tự động gợi ý ghế** (CSP/Graph Clustering) bên cạnh kéo thả thủ công. |
| UC-11 | Quét Mã QR Check-in Sảnh | UC-11 | ➕ Nâng cấp: App React Native hỗ trợ **Offline mode** (SQLite sync sau). |
| UC-12 | Tra Cứu Vị Trí Bàn Ăn | *(Tích hợp trong UC-11)* | Không đổi. |
| UC-13 | Xếp Bàn Khách Vãng Lai | UC-14 | ➕ Nâng cấp: **Phân bàn khách vãng lai VIP** với quy trình ưu tiên. |
| UC-14 | Gửi Tiền Mừng VietQR | UC-18 | ➕ Nâng cấp: Hỗ trợ **đa tiền tệ** (VietQR + Stripe + PayPal + VNPay) cho khách quốc tế. |
| UC-15 | Quản Lý Sổ Mừng & Xuất Excel | UC-18 | ➕ Nâng cấp: Tích hợp đối soát tự động với sổ chi phí (UC-19). |
| UC-16 | Sinh Văn Bản Thiệp & Thư Cảm Ơn AI | UC-17 | ➕ Nâng cấp: Sinh thư cảm ơn **đa ngôn ngữ** (Việt, Anh, Nhật, Hàn). |
| UC-17 | Quản Trị Mẫu Thiệp & Người Dùng | UC-22 đến UC-25 | ➕ Mở rộng thành 4 UC quản trị SaaS: Multi-Tenant, API Keys, Monitoring, GDPR. |

### 3.2 Use Cases Hoàn Toàn Mới (Chỉ Có Trong Scaled-Up)

| Mã UC | Tên Use Case Mới | Tác Nhân Chính | Mô Tả Ngắn |
| :--- | :--- | :--- | :--- |
| 🆕 UC-03 | **Phân Quyền Thiệp Theo Nhóm VIP** | Host | Khách VIP chỉ thấy sự kiện được mời, khách thường không thấy After-party. |
| 🆕 UC-06 | **Thu Thập Ảnh Selfie Cho AI Face** | Guest | Khách upload Selfie khi RSVP để AI nhận diện khuôn mặt trong Photobooth sau tiệc. |
| 🆕 UC-09 | **Chạy Giải Thuật AI Gợi Ý Ghế** | AI .NET Service | Thuật toán CSP/Graph Clustering tự động phân bổ 1.000+ khách vào bàn ăn dựa trên ràng buộc. |
| 🆕 UC-12 | **In Thẻ Tên & Vé Bàn Tại Sảnh** | Staff (React Native) | Lễ tân in thẻ tên khách bằng Thermal Printer ngay tại quầy đón tiếp. |
| 🆕 UC-13 | **Trình Chiếu Live Photo Wall** | AI + SignalR | Màn hình LED tại sảnh tự động trình chiếu ảnh khách vừa check-in qua SignalR realtime. |
| 🆕 UC-15 | **Quét & Tag AI Khuôn Mặt Khách** | AI .NET Service | Nhận diện khuôn mặt khách trong hàng trăm ảnh nhiếp ảnh gia và tự phân loại album cá nhân. |
| 🆕 UC-16 | **Tự Động Gửi Album Ảnh Cá Nhân** | Guest + Bot | Sau tiệc, hệ thống tự gửi album ảnh riêng cho từng khách qua Zalo/WhatsApp. |
| 🆕 UC-19 | **Lập Sổ Chi Phí Đám Cưới** | Host + Planner | Quản lý hợp đồng nhà hàng, tiền cọc nhiếp ảnh, đối soát với sổ mừng. |
| 🆕 UC-20 | **Dashboard Thực Đơn Cho Nhà Hàng** | Vendor Partner | Nhà hàng xem số mâm tiệc thực tế, bao nhiêu suất chay/kiêng để chuẩn bị cỗ chính xác. |
| 🆕 UC-21 | **Đồng Bộ Tiến Độ Cho Planner** | Wedding Planner | Dashboard quản lý lịch trình nhiều đám cưới cùng lúc, phân bổ ngân sách theo milestones. |

---

## 4. So Sánh Kiến Trúc Công Nghệ (Technology Architecture Comparison)

| Thành Phần | 📘 Standard Capstone | 🚀 Scaled-Up Enterprise | Ghi Chú |
| :--- | :--- | :--- | :--- |
| **Backend** | .NET 8 Monolith (ASP.NET Core Web API) | .NET 8 **Microservices** (tách Auth, RSVP, Seating-AI, Media-Vision, Payment) | Từ 1 server lên kiến trúc phân tán. |
| **Frontend Web** | React (TypeScript, TailwindCSS, dnd-kit) | React (Giữ nguyên) | Không đổi. |
| **Mobile App** | React Native (Expo) | React Native + **Offline SQLite + Background Sync** | Thêm khả năng hoạt động khi mất mạng. |
| **Realtime** | ASP.NET Core SignalR Hub | SignalR Hub + **Redis Backplane** | Mở rộng chiều ngang nhiều node. |
| **Database** | PostgreSQL 16 (EF Core) | PostgreSQL 16 + **Qdrant/Milvus Vector DB** cho AI Face | Thêm Vector DB cho nhận diện khuôn mặt. |
| **Cache** | Redis 7 | Redis 7 Enterprise Cluster | Nâng cấp lên cluster. |
| **Message Queue** | *(Không có)* | **RabbitMQ / Apache Kafka** | Thêm event streaming cho check-in đồng thời. |
| **AI** | Google Gemini API (Sinh văn bản) | Gemini API + **OpenCV / InsightFace** (Vision AI) | Thêm Computer Vision nhận diện khuôn mặt. |
| **Payment** | VietQR / PayOS (Sandbox) | VietQR + **Stripe + PayPal + VNPay** | Thêm đa cổng thanh toán quốc tế. |
| **Notification** | *(Thủ công qua link)* | **Zalo ZNS + WhatsApp Bot + SMS OTP** | Thêm hệ thống thông báo đa kênh tự động. |
| **Security** | JWT Bearer + TLS 1.3 | JWT + TLS + **Cloudflare WAF + HashiCorp Vault + GDPR** | Thêm chuẩn bảo mật doanh nghiệp. |
| **Hosting** | Docker + GitHub Actions + Azure/Vercel | **Kubernetes (AKS/EKS)** + Docker + CI/CD | Nâng cấp lên Kubernetes orchestration. |

---

## 5. So Sánh Yêu Cầu Phi Chức Năng (NFR Comparison)

| Chỉ Số | 📘 Standard | 🚀 Scaled-Up | Mức Nâng Cấp |
| :--- | :--- | :--- | :--- |
| **Concurrent Users** | 500 | 10.000+ | ×20 |
| **Tải trang thiệp Mobile** | < 1.5s | < 1.5s | Giữ nguyên |
| **Độ trễ Check-in** | < 1s (online) | < 100ms (**Offline mode**) | ×10 nhanh hơn |
| **Độ trễ SignalR Realtime** | < 300ms | < 300ms | Giữ nguyên |
| **Uptime** | 99.5% | 99.9% | Nâng cấp SLA |
| **AI Face Recognition** | *(Không có)* | < 2s / ảnh | Hoàn toàn mới |
| **Bảo mật** | JWT + TLS 1.3 | JWT + TLS + GDPR + ISO 27001 | Thêm chuẩn quốc tế |
| **Đa ngôn ngữ** | Tiếng Việt | Việt + Anh + Nhật + Hàn | Thêm 3 ngôn ngữ |
| **Đa tiền tệ** | VND (VietQR Sandbox) | VND + USD + EUR + JPY | Thêm 3 loại tiền |

---

## 6. Tóm Tắt: Scaled-Up Thêm Những Gì So Với Standard?

```mermaid
mindmap
  root((Scaled-Up thêm gì?))
    Tác nhân mới (+3)
      Wedding Planner
      Vendor Partner (Nhà hàng)
      Notification Bot (Zalo/WhatsApp)
    Use Cases mới (+8)
      Quản lý Đa sự kiện con
      AI Auto-Seating Solver
      Photobooth AI Face Tagging
      Album Ảnh Cá Nhân AI
      In Thẻ Tên Thermal Printer
      Live Photo Wall SignalR
      Sổ Chi Phí & Hợp Đồng
      Dashboard Thực Đơn Nhà Hàng
    Công nghệ mới
      .NET Microservices
      React Native Offline SQLite
      RabbitMQ / Kafka
      Vector DB (Qdrant) cho AI Face
      Zalo ZNS / WhatsApp Bot
      Stripe / PayPal đa tiền tệ
    Hạ tầng mới
      Kubernetes orchestration
      Redis Enterprise Cluster
      Cloudflare WAF
      GDPR & ISO 27001
```
