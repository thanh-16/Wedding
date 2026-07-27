# InviteMe Enterprise – Đặc Tả Actor & Use Case Mở Rộng (Bản 2: Scaled-Up Enterprise Version)

> **Tên thương mại**: InviteMe Enterprise Platform  
> **Phiên bản**: 2.5.0-Enterprise  
> **Phạm vi**: Hệ thống SaaS Thương mại hóa Đa đám cưới & Đa sự kiện (Multi-Tenant & Multi-Event Ecosystem)  
> **Trạng thái**: Hoàn thiện / Tài liệu Mở rộng Quy mô Chuyên sâu  

---

## 1. Tổng Quan Phạm Vi Hệ Thống Scaled-Up (Enterprise Scope Overview)

Phiên bản Mở rộng (Scaled-Up Version) nâng cấp InviteMe từ một ứng dụng quản lý đám cưới đơn lẻ thành một **Hệ sinh thái Quản trị Tiệc cưới Thông minh Đa sự kiện & Đa thuê bao (Multi-Tenant Enterprise SaaS)**. Hệ thống mở rộng quy mô hỗ trợ các tiệc cưới quy mô lớn (> 2.000 khách), tích hợp trí tuệ nhân tạo thị giác (Computer Vision AI Photobooth), tự động hóa xếp bàn theo giải thuật tối ưu ràng buộc, gửi tin nhắn đa kênh (Zalo ZNS / WhatsApp) và quản lý tài chính cho Wedding Planner & Nhà hàng.

---

## 2. Danh Mục Tác Nhân Hệ Thống Mở Rộng (8 Actors Catalog)

```mermaid
mindmap
  root((Tác nhân Enterprise))
    Tác nhân Con người
      ACT-01: Couple Host (Chủ tiệc)
      ACT-02: Wedding Guest (Khách mời VIP/Quốc tế)
      ACT-03: Reception Staff (Lễ tân tiệc)
      ACT-04: Wedding Planner (Điều phối viên tiệc)
      ACT-05: Vendor Partner (Nhà hàng/Nhiếp ảnh/Decor)
      ACT-06: Platform Super Admin (Quản trị viên SaaS)
    Tác nhân Hệ thống & AI
      ACT-07: AI & Vision Assistant (Gemini & Face AI)
      ACT-08: Notification Bot Gateway (Zalo ZNS / WhatsApp)
```

| Mã Actor | Tên Actor | Loại Actor | Vai Trò & Quyền Hạn Trong Hệ Thống Enterprise |
| :--- | :--- | :--- | :--- |
| **ACT-01** | **Couple (Host)** | Primary (Human) | Chủ đám cưới: Quản lý chuỗi đa sự kiện, phê duyệt sơ đồ bàn ăn AI, xem sổ thu chi tài chính & album ảnh AI. |
| **ACT-02** | **Wedding Guest** | Primary (Human) | Khách mời (VIP/Quốc tế): Nhận thiệp đa ngôn ngữ, RSVP chuỗi sự kiện con, đăng ký ảnh Selfie AI, mừng tiền đa tiền tệ (VietQR/Stripe). |
| **ACT-03** | **Reception Staff** | Primary (Human) | Lễ tân sảnh tiệc: Sử dụng PWA Scanner Offline để quét mã QR check-in, tra cứu bàn ăn, in thẻ tên khách tại chỗ. |
| **ACT-04** | **Wedding Planner** | Primary (Human) | Đơn vị tổ chức tiệc chuyên nghiệp: Quản lý nhiều đám cưới cùng lúc, phân bổ ngân sách, giám sát lịch trình tiến độ. |
| **ACT-05** | **Vendor Partner** | External (Human) | Đối tác dịch vụ (Nhà hàng/Catering/Decor): Xem báo cáo số lượng mâm tiệc thực tế, món ăn kiêng/chay thời gian thực. |
| **ACT-06** | **Platform Super Admin** | Primary (Human) | Quản trị viên SaaS: Quản lý các gói thuê bao doanh nghiệp (Tenants), cấu hình cổng API Zalo/VietQR/AI. |
| **ACT-07** | **AI & Vision Assistant** | Secondary (System) | Trợ lý AI & Thị giác máy tính: Tự động sắp xếp bàn ăn (Seating Solver), nhận diện khuôn mặt khách trong Photobooth & tạo thư cảm ơn. |
| **ACT-08** | **Notification Bot Gateway** | External (System) | Cổng thông báo tự động: Đẩy tin nhắn thiệp cưới, mã QR Pass Ticket và nhắc nhở RSVP qua Zalo ZNS, WhatsApp, SMS OTP. |

---

## 3. Sơ Đồ Tổng Quan Use Case Hệ Thống Enterprise (25 Use Cases)

```mermaid
flowchart LR
    subgraph Actors["Danh Mục 8 Tác Nhân Enterprise"]
        ACT1["ACT-01: Couple (Host)"]
        ACT2["ACT-02: Wedding Guest"]
        ACT3["ACT-03: Reception Staff"]
        ACT4["ACT-04: Wedding Planner"]
        ACT5["ACT-05: Vendor Partner"]
        ACT6["ACT-06: Super Admin"]
        ACT7["ACT-07: AI & Vision Assistant"]
        ACT8["ACT-08: Notification Bot"]
    end

    subgraph Enterprise_Boundary["InviteMe Enterprise System Boundary"]
        subgraph Mod1["Phân Hệ 1: Thiệp & Đa Sự Kiện"]
            UC01["UC-01: Quản Lý Chuỗi Đa Sự Kiện (Sub-Events)"]
            UC02["UC-02: Thiết Kế Thiệp Đa Ngôn Ngữ (Multi-Lang)"]
            UC03["UC-03: Phân Quyền Thiệp Cá Nhân Theo Nhóm VIP"]
        end

        subgraph Mod2["Phân Hệ 2: RSVP & Bot Tự Động"]
            UC04["UC-04: Xác Nhận RSVP Đa Sự Kiện & Ủy Quyền"]
            UC05["UC-05: Gửi Thiệp Zalo ZNS / WhatsApp Bot"]
            UC06["UC-06: Thu Thập Ảnh Selfie Cho AI Face Tagging"]
            UC07["UC-07: Tự Động Nhắc RSVP Qua SMS OTP / Zalo"]
        end

        subgraph Mod3["Phân Hệ 3: AI Auto-Seating Optimizer"]
            UC08["UC-08: Thiết Lập Ràng Buộc Xếp Bàn (Constraints)"]
            UC09["UC-09: Chạy Giải Thuật AI Tự Động Gợi Ý Ghế"]
            UC10["UC-10: Điều Chỉnh Sơ Đồ Bàn Drag-and-Drop"]
        end

        subgraph Mod4["Phân Hệ 4: PWA Offline Check-In & Live Wall"]
            UC11["UC-11: Quét Mã QR Check-in PWA Offline"]
            UC12["UC-12: In Thẻ Tên & Vé Bàn Tại Sảnh (Thermal Print)"]
            UC13["UC-13: Trình Chiếu Màn Hình Live Photo Wall"]
            UC14["UC-14: Tiếp Nhận & Phân Bàn Khách Vãng Lai VIP"]
        end

        subgraph Mod5["Phân Hệ 5: AI Photobooth & Album Phân Loại"]
            UC15["UC-15: Quét & Tag AI Khuôn Mặt Khách Vào Album"]
            UC16["UC-16: Tự Động Gửi Album Ảnh Cá Nhân Sau Tiệc"]
            UC17["UC-17: Gợi Ý Thư Cảm Ơn AI Đa Ngôn Ngữ"]
        end

        subgraph Mod6["Phân Hệ 6: Tài Chính & Quản Lý Đối Tác"]
            UC18["UC-18: Quản Lý Sổ Thu Tiền Mừng (VietQR/Stripe)"]
            UC19["UC-19: Lập Sổ Chi Phí Đám Cưới & Hợp Đồng"]
            UC20["UC-20: Cung Cấp Dashboard Thực Đơn Cho Nhà Hàng"]
            UC21["UC-21: Đồng Bộ Tiến Đồ Cho Wedding Planner"]
        end

        subgraph Mod7["Phân Hệ 7: SaaS Admin & Hạ Tầng"]
            UC22["UC-22: Quản Lý Gói Dịch Vụ SaaS Multi-Tenant"]
            UC23["UC-23: Quản Lý API Keys (Zalo, VietQR, AI)"]
            UC24["UC-24: Giám Sát Tải Hệ Thống Realtime (Kafka)"]
            UC25["UC-25: Quản Lý Quyền Riêng Tư & Xóa Dữ Liệu AI"]
        end
    end

    ACT1 --> UC01
    ACT1 --> UC02
    ACT1 --> UC03
    ACT1 --> UC10
    ACT1 --> UC18
    ACT1 --> UC19

    ACT2 --> UC04
    ACT2 --> UC06
    ACT2 --> UC16

    ACT3 --> UC11
    ACT3 --> UC12
    ACT3 --> UC14

    ACT4 --> UC01
    ACT4 --> UC08
    ACT4 --> UC21

    ACT5 --> UC20

    ACT7 --> UC09
    ACT7 --> UC15
    ACT7 --> UC17

    ACT8 --> UC05
    ACT8 --> UC07

    ACT6 --> UC22
    ACT6 --> UC23
    ACT6 --> UC24
    ACT6 --> UC25
```

---

## 4. Ma Trận Tác Nhân Enterprise vs Use Case (Enterprise Actor-to-UC Matrix)

| Mã UC | Tên Use Case | Host | Guest | Staff | Planner | Vendor | Admin | AI | Bot |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **UC-01** | Quản Lý Chuỗi Đa Sự Kiện | **Chính** | | | Phụ | | | | |
| **UC-02** | Thiết Kế Thiệp Đa Ngôn Ngữ | **Chính** | | | Phụ | | | | |
| **UC-03** | Phân Quyền Thiệp Theo Nhóm VIP | **Chính** | | | Phụ | | | | |
| **UC-04** | Xác Nhận RSVP Đa Sự Kiện | | **Chính** | | | | | | |
| **UC-05** | Gửi Thiệp Zalo ZNS / WhatsApp | | Phụ | | | | | | **Chính** |
| **UC-06** | Thu Thập Ảnh Selfie Cho AI Face | | **Chính** | | | | | Phụ | |
| **UC-07** | Tự Động Nhắc RSVP Qua Zalo/SMS | | Phụ | | | | | | **Chính** |
| **UC-08** | Thiết Lập Ràng Buộc Xếp Bàn | **Chính** | | | **Chính** | | | | |
| **UC-09** | Chạy Giải Thuật AI Gợi Ý Ghế | Phụ | | | Phụ | | | **Chính** | |
| **UC-10** | Điều Chỉnh Sơ Đồ Bàn Drag-and-Drop | **Chính** | | | Phụ | | | | |
| **UC-11** | Quét QR Check-in PWA Offline | | Phụ | **Chính** | | | | | |
| **UC-12** | In Thẻ Tên & Vé Bàn Tại Sảnh | | Phụ | **Chính** | | | | | |
| **UC-13** | Trình Chiếu Live Photo Wall | Phụ | Phụ | Phụ | | | | **Hỗ trợ** | |
| **UC-14** | Phân Bàn Khách Vãng Lai VIP | | Phụ | **Chính** | | | | | |
| **UC-15** | Quét & Tag AI Khuôn Mặt Khách | | | | | Phụ | | **Chính** | |
| **UC-16** | Tự Động Gửi Album Ảnh Cá Nhân | | **Chính** | | | | | Phụ | **Hỗ trợ** |
| **UC-17** | Gợi Ý Thư Cảm Ơn AI Đa Ngôn Ngữ | **Chính** | | | | | | **Hỗ trợ** | |
| **UC-18** | Quản Lý Sổ Thu Tiền Mừng | **Chính** | Phụ | | | | | | |
| **UC-19** | Lập Sổ Chi Phí & Hợp Đồng | **Chính** | | | **Chính** | | | | |
| **UC-20** | Dashboard Thực Đơn Cho Nhà Hàng | | | | | **Chính** | | | |
| **UC-21** | Đồng Bộ Tiến Độ Cho Planner | | | | **Chính** | | | | |
| **UC-22** | Quản Lý Gói Dịch Vụ SaaS Multi-Tenant | | | | | | **Chính** | | |
| **UC-23** | Quản Lý API Keys Zalo/VietQR/AI | | | | | | **Chính** | | |
| **UC-24** | Giám Sát Tải Realtime Kafka | | | | | | **Chính** | | |
| **UC-25** | Quản Lý Riêng Tư & Xóa Dữ Liệu AI | | Phụ | | | | **Chính** | | |

---

## 5. Đặc Tả Nổi Bật Các Use Case Đột Phá (Enterprise Key Use Case Highlights)

### UC-09: Chạy Giải Thuật AI Tự Động Gợi Ý Ghế (AI Auto-Seating Constraint Solver)
- **Tác nhân chính**: ACT-07 (AI & Vision Assistant)
- **Tác nhân kích hoạt**: ACT-01 (Host) hoặc ACT-04 (Wedding Planner)
- **Luồng sự kiện**:
  1. Host/Planner thiết lập các quy tắc ràng buộc (Constraints): "Họ Ngoại ngồi bàn 1-4", "Bạn đại học ngồi cùng bàn", "Khách VIP ưu tiên sát sân khấu", "Khách ăn chay nhóm chung 1 bàn".
  2. Kích hoạt nút "AI Generate Seating Plan".
  3. Microservice `Seating-AI-Service` chạy giải thuật CSP / Graph Clustering phân bổ ghế cho 1.000+ khách trong `< 3 giây`.
  4. Trả về sơ đồ gợi ý kèm chỉ số tối ưu (Optimization Score %). Host chỉ cần tinh chỉnh nhẹ.

### UC-11: Quét Mã QR Check-in PWA Offline (Offline-First PWA QR Scanner)
- **Tác nhân chính**: ACT-03 (Reception Staff)
- **Luồng sự kiện**:
  1. PWA Scanner tự động lưu trữ danh sách khách mã hóa vào Local IndexedDB trước giờ tiệc.
  2. Khi sảnh tiệc bị mất Wi-Fi/4G, Lễ tân vẫn quét mã QR bình thường.
  3. PWA đối soát trực tiếp trên IndexedDB local và hiển thị bàn ăn trong `< 100ms`.
  4. Khi có lại mạng, PWA tự động đồng bộ (Background Sync) bản ghi check-in về server và Kafka event stream.

### UC-15: Quét & Tag AI Khuôn Mặt Khách Vào Album (AI Photobooth Face Tagging)
- **Tác nhân chính**: ACT-07 (AI & Vision Assistant)
- **Luồng sự kiện**:
  1. Khách gửi 1 ảnh selfie khi RSVP (UC-06). Vector khuôn mặt (512-d embeddings) được trích xuất lưu vào Vector DB (Qdrant/Milvus).
  2. Nhiếp ảnh gia tải hàng trăm ảnh sự kiện tiệc cưới lên Photobooth Hub.
  3. AI Microservice quét đệ quy các khuôn mặt trong ảnh sự kiện và so sánh khoảng cách Cosine Similarity với Vector DB.
  4. Tự động gom album ảnh cá nhân hóa cho từng khách và kích hoạt Notification Bot gửi liên kết album riêng cho khách qua Zalo.
