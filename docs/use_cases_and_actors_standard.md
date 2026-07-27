# InviteMe – Đặc Tả Actor & Use Case (Bản 1: Chuẩn Đồ Án Capstone FA26SE080)

> **Mã đề tài**: FA26SE080  
> **Dự án**: InviteMe – Digital Wedding Invitation and Guest Management Platform  
> **Giảng viên hướng dẫn**: Ms. Lê Thị Quỳnh Chi (`chiltq6@fe.edu.vn`)  
> **Phiên bản tài liệu**: 1.0.0 (Standard Capstone Scope)  
> **Trạng thái**: Hoàn thiện / Chuẩn khớp 100% hồ sơ đăng ký đề tài  

---

## 1. Tổng Quan Phạm Vi Đề Tài Capstone (Capstone Scope Overview)

Tài liệu này quy định danh mục **Tác nhân (Actors)** và **Trường hợp sử dụng (Use Cases - UCs)** bám sát 100% theo nội dung Hồ sơ Đăng ký Đề tài Capstone **FA26SE080**. Phạm vi tập trung vào giải quyết bài toán cốt lõi cho một đám cưới Việt Nam: Tạo thiệp cưới điện tử cá nhân hóa, thu thập RSVP thời gian thực, kéo thả sơ đồ bàn ăn, đón khách quét mã QR tại sảnh tiệc và trợ lý AI soạn thảo văn bản.

---

## 2. Danh Mục Tác Nhân Hệ Thống (Actor Catalog - 5 Actors)

Hệ thống bao gồm 4 Tác nhân con người và 1 Tác nhân hệ thống AI:

```mermaid
mindmap
  root((Tác nhân Standard))
    ACT-01: Couple Host (Cô dâu Chú rể)
    ACT-02: Wedding Guest (Khách mời)
    ACT-03: Reception Staff (Nhân viên lễ tân sảnh)
    ACT-04: Platform Administrator (Quản trị viên)
    ACT-05: AI Assistant (Trợ lý AI Gemini)
```

| Mã Actor | Tên Actor | Loại Actor | Mô Tả Vai Trò Theo Hồ Sơ Đăng Ký FA26SE080 |
| :--- | :--- | :--- | :--- |
| **ACT-01** | **Couple (Host)** | Primary (Human) | Cô dâu & Chú rể quản lý đám cưới: Chọn mẫu thiệp, nhập danh sách khách, gửi link/QR cá nhân hóa, theo dõi RSVP live, xếp bàn kéo thả, xem sổ mừng & gửi thư cảm ơn AI. |
| **ACT-02** | **Wedding Guest** | Primary (Human) | Khách mời: Mở thiệp cá nhân hóa, phản hồi RSVP (+người đi kèm, ghi chú ăn uống), quét QR check-in tại sảnh, chuyển tiền mừng & gửi lời chúc qua VietQR (sandbox). |
| **ACT-03** | **Reception Staff** | Primary (Human) | Nhân viên lễ tân ngày cưới: Quét mã QR Pass Ticket bằng camera điện thoại, tra cứu số bàn ăn cho khách, tiếp nhận khách vãng lai (walk-in). |
| **ACT-04** | **Administrator** | Primary (Human) | Quản trị viên hệ thống: Quản lý danh mục mẫu thiệp (templates), tài khoản người dùng, gói cước subscription, kiểm duyệt nội dung & xem báo cáo analytics. |
| **ACT-05** | **AI Assistant** | Secondary (System) | Trợ lý văn bản AI (Google Gemini): Sinh câu từ thiệp cưới theo tông giọng tùy chọn (Formal, Warm, Humorous) và tạo thư cảm ơn cá nhân hóa post-wedding. |

---

## 3. Sơ Đồ Tổng Quan Use Case (System Use Case Diagram)

```mermaid
flowchart LR
    subgraph Actors["Danh Mục Tác Nhân Capstone"]
        ACT1["ACT-01: Couple (Host)"]
        ACT2["ACT-02: Wedding Guest"]
        ACT3["ACT-03: Reception Staff"]
        ACT4["ACT-04: Administrator"]
        ACT5["ACT-05: AI Assistant"]
    end

    subgraph InviteMe_System["InviteMe System Boundary"]
        subgraph Mod1["Module 1: Invitation Builder"]
            UC01["UC-01: Chọn & Tùy Biến Mẫu Thiệp"]
            UC02["UC-02: Xuất Bản Trang Thiệp Cưới"]
        end

        subgraph Mod2["Module 2: Guest & Token Engine"]
            UC03["UC-03: Nhập & Quản Lý Khách từ Excel"]
            UC04["UC-04: Sinh Link Token & QR Pass Ticket"]
        end

        subgraph Mod3["Module 3: RSVP & Live Dashboard"]
            UC05["UC-05: Mở Thiệp Cá Nhân Phía Khách"]
            UC06["UC-06: Phản Hồi RSVP & Người Đi Kèm"]
            UC07["UC-07: Dashboard RSVP & Headcount Live"]
            UC08["UC-08: Gửi Nhắc Nhở RSVP"]
        end

        subgraph Mod4["Module 4: Drag-and-Drop Seating"]
            UC09["UC-09: Thiết Lập Sơ Đồ Bàn Ăn Sảnh Tiệc"]
            UC10["UC-10: Kéo Thả Xếp Ghế Cho Khách"]
        end

        subgraph Mod5["Module 5: Day-Of Reception & Gift Book"]
            UC11["UC-11: Quét Mã QR Check-in Tại Sảnh"]
            UC12["UC-12: Tra Cứu Vị Trí Bàn Ăn Cho Khách"]
            UC13["UC-13: Tiếp Nhận & Xếp Bàn Khách Vãng Lai"]
            UC14["UC-14: Gửi Tiền Mừng VietQR & Lời Chúc"]
            UC15["UC-15: Quản Lý Sổ Mừng & Xuất File Excel"]
        end

        subgraph Mod6["Module 6: AI Content & Admin"]
            UC16["UC-16: Sinh Văn Bản Thiệp & Thư Cảm Ơn AI"]
            UC17["UC-17: Quản Trị Mẫu Thiệp & Người Dùng"]
        end
    end

    ACT1 --> UC01
    ACT1 --> UC02
    ACT1 --> UC03
    ACT1 --> UC04
    ACT1 --> UC07
    ACT1 --> UC09
    ACT1 --> UC10
    ACT1 --> UC15
    ACT1 --> UC16

    ACT2 --> UC05
    ACT2 --> UC06
    ACT2 --> UC14

    ACT3 --> UC11
    ACT3 --> UC12
    ACT3 --> UC13

    ACT5 --> UC16
    ACT4 --> UC17
```

---

## 4. Ma Trận Tác Nhân vs Use Case (Actor-to-Use-Case Matrix)

| Mã UC | Tên Use Case | ACT-01 (Host) | ACT-02 (Guest) | ACT-03 (Staff) | ACT-04 (Admin) | ACT-05 (AI) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **UC-01** | Chọn & Tùy Biến Mẫu Thiệp | **Chính** | | | | |
| **UC-02** | Xuất Bản Trang Thiệp Cưới | **Chính** | | | | |
| **UC-03** | Nhập Danh Sách Khách từ Excel | **Chính** | | | | |
| **UC-04** | Sinh Link Token & QR Pass Ticket | **Chính** | | | | |
| **UC-05** | Mở Thiệp Cá Nhân Phía Khách | | **Chính** | | | |
| **UC-06** | Phản Hồi RSVP & Người Đi Kèm | Phụ | **Chính** | | | |
| **UC-07** | Dashboard RSVP & Headcount Live | **Chính** | | | | |
| **UC-08** | Gửi Tin Nhắc Nhở RSVP | Phụ | Nhận | | | |
| **UC-09** | Thiết Lập Sơ Đồ Bàn Ăn Sảnh Tiệc | **Chính** | | | | |
| **UC-10** | Kéo Thả Xếp Ghế Cho Khách | **Chính** | | | | |
| **UC-11** | Quét Mã QR Check-in Tại Sảnh | Phụ | Phụ | **Chính** | | |
| **UC-12** | Tra Cứu Vị Trí Bàn Ăn Cho Khách | | Phụ | **Chính** | | |
| **UC-13** | Xếp Bàn Khách Vãng Lai | Phụ | Phụ | **Chính** | | |
| **UC-14** | Gửi Tiền Mừng VietQR & Lời Chúc | | **Chính** | | | |
| **UC-15** | Quản Lý Sổ Mừng & Xuất File Excel | **Chính** | | | | |
| **UC-16** | Sinh Văn Bản Thiệp & Thư Cảm Ơn AI | **Chính** | | | | **Hỗ trợ** |
| **UC-17** | Quản Trị Mẫu Thiệp & Người Dùng | | | | **Chính** | |

---

## 5. Tóm Tắt Luồng Đặc Tả Các Use Case Cốt Lõi (Standard UC Summary)

- **UC-01 (Tùy biến thiệp)**: Host chọn template (Classic, Modern, Rustic), tải ảnh Hero/Gallery, nhập thông tin dâu rể, lưu vào `WEDDING_PAGES.page_config`.
- **UC-04 (Sinh Token & QR)**: Spring Boot Token Engine sinh chuỗi SHA-256 duy nhất 256-bit entropy cho từng bản ghi `GUESTS`.
- **UC-06 (Xác nhận RSVP)**: Khách chọn Attending/Declined, nhập người đi kèm, gửi qua Next.js Mobile Web, phát tín hiệu WebSocket STOMP về Dashboard.
- **UC-10 (Kéo thả xếp bàn)**: Host kéo thả tên khách vào sơ đồ bàn ăn Dnd-Kit, hệ thống tự động kiểm tra số chỗ và đổi màu đỏ nếu bị over-capacity.
- **UC-11 (Quét QR Check-in sảnh)**: Lễ tân dùng PWA Scanner quét QR của khách ➔ Backend kiểm tra ➔ Hiển thị lớn "Bàn 5 - Bạn Cấp 3" trong `< 1s`.
- **UC-14 (VietQR & Sổ mừng)**: Khách quét mã VietQR động để chuyển khoản mừng tiệc ➔ Callback ghi nhận số tiền và hiển thị lời chúc lên Wish Wall.
- **UC-16 (AI Assistant Gemini)**: Host chọn tông giọng (Formal, Intimate, Funny) ➔ Gemini API sinh văn bản thiệp cưới và thư cảm ơn cá nhân hóa.
