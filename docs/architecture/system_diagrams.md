# InviteMe – Kiến Trúc Hệ Thống & Biểu Đồ UML (System Architecture & Diagrams)

Tài liệu này chứa toàn bộ các biểu đồ trực quan và sơ đồ kỹ thuật cho nền tảng **InviteMe (Thiệp cưới điện tử & Quản lý khách mời)**, được thiết kế theo chuẩn bộ công nghệ cốt lõi **.NET 8 (C#) Backend Core, React Frontend Web và React Native Mobile App**.

---

## 1. Sơ Đồ Kiến Trúc Hệ Thống Tổng Quan (Overall System Architecture)

Sơ đồ thể hiện sự phân tách giữa ứng dụng React Web Client, App Mobile React Native, Server ASP.NET Core Web API, PostgreSQL, Redis và các dịch vụ tích hợp bên ngoài (Gemini AI, VietQR, SignalR Hub).

```mermaid
flowchart TB
    subgraph Clients["Tầng Client (React Web & React Native App)"]
        GuestApp["Trình duyệt Mobile Khách Mời\n(Trang thiệp RSVP React Web App)"]
        HostConsole["Console Quản Trị Cặp Đôi\n(React Web + Dnd-Kit Xếp Bàn)"]
        StaffScanner["App Lễ Tân Sảnh Tiệc\n(React Native Scanner App)"]
        AdminPortal["Portal Quản Trị Hệ Thống\n(React Web Admin Dashboard)"]
    end

    subgraph CDN_Gateway["Tầng Mạng & Edge Gateway"]
        VercelEdge["Vercel / Cloudflare Edge CDN"]
        NginxGateway["Nginx Reverse Proxy / Load Balancer\n(Rate Limiting & SSL Termination)"]
    end

    subgraph ApplicationTier["Tầng Backend Application (.NET 8 Web API Core)"]
        AuthService["Auth & Token Service\n(ASP.NET Core Identity + JWT / Tokenized Links)"]
        InvitationService["Invitation & Template Service\n(EF Core Template Engine & Customization)"]
        RSVPService["RSVP & Headcount Engine\n(Đồng bộ Phản hồi & Người đi kèm)"]
        SeatingService["Seating Manager Service\n(Logic Sơ đồ & Gán Ghế Bàn Ăn)"]
        CheckInService["Day-Of Check-In Service\n(Quét QR & SignalR Realtime Hub)"]
        AIService["AI Wording Assistant Service\n(Gemini API .NET Adapter)"]
        GiftService["Gift Book Service\n(VietQR Dynamic Payload Generator)"]
    end

    subgraph DataStorage["Tầng Dữ Liệu & Bộ Nhớ Đệm"]
        PostgresDB[("PostgreSQL 16\nCơ Sở Dữ Liệu Quan Hệ (EF Core)")]
        RedisCache[("Redis Cache & SignalR Backplane\nSession & Broker Realtime")]
    end

    subgraph ExternalServices["Dịch Vụ Tích Hợp Bên Ngoài"]
        GeminiAPI["Google Gemini LLM API\n(Trợ Lý Sinh Văn Bản AI)"]
        VietQRApi["VietQR / PayOS Banking API\n(Cổng Quét Tiền Mừng Sandbox)"]
        S3Storage["AWS S3 / Cloudinary\n(Lưu Trữ Album Ảnh Thiệp)"]
    end

    GuestApp --> VercelEdge
    HostConsole --> VercelEdge
    StaffScanner --> NginxGateway
    AdminPortal --> NginxGateway
    VercelEdge --> NginxGateway

    NginxGateway --> AuthService
    NginxGateway --> InvitationService
    NginxGateway --> RSVPService
    NginxGateway --> SeatingService
    NginxGateway --> CheckInService
    NginxGateway --> AIService
    NginxGateway --> GiftService

    AuthService --> RedisCache
    RSVPService --> RedisCache
    CheckInService -. "ASP.NET Core SignalR" .-> HostConsole
    CheckInService -. "ASP.NET Core SignalR" .-> StaffScanner

    InvitationService --> PostgresDB
    RSVPService --> PostgresDB
    SeatingService --> PostgresDB
    CheckInService --> PostgresDB
    GiftService --> PostgresDB

    AIService --> GeminiAPI
    GiftService --> VietQRApi
    InvitationService --> S3Storage
```

---

## 2. Sơ Đồ Tổng Quan Use Case Hệ Thống (System Use Case Diagram)

Sơ đồ Use Case định nghĩa mối tương tác giữa các Tác nhân (**Couple Host**, **Wedding Guest**, **Reception Staff**, **Administrator**, **AI Assistant**) và ranh giới phân hệ chức năng trong ứng dụng React Web & React Native.

```mermaid
flowchart LR
    subgraph Actors["Tác Nhân Hệ Thống"]
        Host["Cô Dâu & Chú Rể (Host)"]
        Guest["Khách Mời (Guest)"]
        Staff["Lễ Tân Sảnh Tiệc (Staff)"]
        Admin["Quản Trị Viên (Admin)"]
        AI["Trợ Lý AI (Gemini)"]
    end

    subgraph InviteMe_System["Ranh Giới Hệ Thống InviteMe"]
        UC1["Tùy Biến Thiệp Cưới (React Web)"]
        UC2["Quản Lý Danh Sách Khách"]
        UC3["Sinh Link Token & Mã QR"]
        UC4["Theo Dõi Dashboard RSVP Realtime"]
        UC5["Xếp Bàn Kéo Thả (Dnd-Kit)"]
        UC6["Quản Lý Sổ Mừng Cưới"]

        UC7["Mở Thiệp Cá Nhân Hóa"]
        UC8["Xác Nhận RSVP & Đi Kèm"]
        UC9["Gửi Tiền Mừng VietQR"]
        UC10["Viết Lời Chúc Điện Tử"]

        UC11["Quét Mã QR Check-in (React Native)"]
        UC12["Tra Cứu Số Bàn Ăn"]
        UC13["Xếp Khách Vãng Lai"]

        UC14["Soạn Câu Từ Thiệp AI"]
        UC15["Viết Thư Cảm Ơn AI"]

        UC16["Quản Lý Mẫu Thiệp & User"]
        UC17["Giám Sát Báo Cáo System"]
    end

    Host --> UC1
    Host --> UC2
    Host --> UC3
    Host --> UC4
    Host --> UC5
    Host --> UC6

    Guest --> UC7
    Guest --> UC8
    Guest --> UC9
    Guest --> UC10

    Staff --> UC11
    Staff --> UC12
    Staff --> UC13

    AI --> UC14
    AI --> UC15
    Host -. "Sử dụng" .-> UC14
    Host -. "Sử dụng" .-> UC15

    Admin --> UC16
    Admin --> UC17
```

---

## 3. Biểu Đồ Trình Tự 1: Quyết Định RSVP & Xác Thực Tokenized Link (Sequence Diagram)

Trình tự thể hiện quá trình khách mời click vào liên kết cá nhân hóa, xác thực mã Token an toàn trong ASP.NET Core Backend, submit dữ liệu RSVP và tự động phát tín hiệu SignalR Hub cập nhật tức thì lên Dashboard chủ tiệc.

```mermaid
sequenceDiagram
    autonumber
    actor Guest as Khách Mời Đám Cưới
    participant Frontend as React Web App
    participant Gateway as Nginx Gateway
    participant Backend as ASP.NET Core Web API
    participant TokenSvc as Token Engine
    participant Cache as Redis Cache
    participant DB as PostgreSQL DB (EF Core)
    participant HostUI as Live Dashboard React

    Guest->>Frontend: Click link cá nhân hóa / Quét QR\n(?token=sha256_token_xyz)
    Frontend->>Gateway: GET /api/v1/invitations/view?token=sha256_token_xyz
    Gateway->>Backend: Chuyển tiếp Request
    Backend->>TokenSvc: Xác thực độ an toàn Token & Hạn chót
    TokenSvc->>Cache: Kiểm tra session khách trong Redis Cache
    alt Cache Miss (Chưa có trong Cache)
        TokenSvc->>DB: EF Core Query Guest by Token UUID
        DB-->>TokenSvc: Trả về thông tin khách & metadata tiệc
        TokenSvc->>Cache: Cache dữ liệu khách (TTL 1 giờ)
    end
    TokenSvc-->>Backend: Đã xác thực khách (Tên, Số người đi kèm tối đa)
    Backend-->>Frontend: 200 OK + Chi tiết thiệp cá nhân hóa

    Guest->>Frontend: Điền RSVP (Tham dự=CÓ, +1 Người đi kèm, Note="Ăn chay")
    Frontend->>Backend: POST /api/v1/rsvp/submit
    Backend->>DB: EF Core Save RSVP Status & Companion Count
    Backend->>Cache: Cập nhật biến đếm thống kê tiệc
    Backend->>HostUI: SignalR Hub Broadcast (EVENT_RSVP_UPDATED)
    Backend-->>Frontend: 200 OK + Vé QR Pass Ticket Check-in
    Frontend-->>Guest: Hiển thị vé QR Pass Ticket & Tên bàn ăn
```

---

## 4. Biểu Đồ Trình Tự 2: Quét Mã QR Check-in Đón Khách Bằng App React Native (Sequence Diagram)

Trình tự minh họa quy trình đón khách ngày cưới tại sảnh nhà hàng, nhân viên lễ tân dùng ứng dụng di động React Native quét mã QR và hệ thống SignalR Hub đồng bộ dữ liệu realtime tức thì lên tất cả màn hình.

```mermaid
sequenceDiagram
    autonumber
    actor Guest as Khách Tới Sảnh Tiệc
    actor Staff as Nhân Viên Lễ Tân
    participant ScannerApp as App React Native Mobile
    participant Backend as ASP.NET Core Web API
    participant SignalR as SignalR Realtime Hub
    participant DB as PostgreSQL DB (EF Core)
    participant Dashboard as React Web Dashboard Cặp Đôi

    Guest->>Staff: Xuất trình vé QR Pass Ticket
    Staff->>ScannerApp: Đưa camera React Native quét mã QR
    ScannerApp->>Backend: POST /api/v1/checkin/scan { qrData: "TICKET-9921-X" }
    Backend->>DB: EF Core Truy vấn thông tin khách & bàn ăn
    
    alt Khách hợp lệ & Đã RSVP
        Backend->>DB: UPDATE guest_checkin SET status='CHECKED_IN', checkin_time=NOW()
        DB-->>Backend: Bản ghi Check-in thành công
        Backend->>SignalR: Broadcast message to SignalR Group /event/{id}/checkin
        SignalR-->>Dashboard: Realtime Push (Khách vừa tới sảnh, Bàn 5)
        SignalR-->>ScannerApp: Check-in thành công + Hiển thị: "Bàn 5 - Bạn Cấp 3"
        ScannerApp-->>Staff: Màn hình xanh lá cây xác nhận trên mobile
        Staff-->>Guest: Chào mừng khách & Hướng dẫn di chuyển tới Bàn 5
    else Khách vãng lai / Chưa có tên trong sơ đồ
        Backend-->>ScannerApp: 404 Khách chưa gán bàn / Khách vãng lai
        ScannerApp-->>Staff: Hiển thị form thêm khách vãng lai
        Staff->>ScannerApp: Nhập Họ tên khách vãng lai & Chọn bàn trống
        ScannerApp->>Backend: POST /api/v1/checkin/walkin
        Backend->>DB: EF Core Tạo bản ghi khách vãng lai mới
        Backend->>SignalR: Phát sự kiện khách vãng lai tới Dashboard React
    end
```

---

## 5. Sơ Đồ Thực Thể Quan Hệ Cơ Sở Dữ Liệu (ERD - Entity Relationship Diagram)

Cấu trúc Schema cơ sở dữ liệu PostgreSQL được ánh xạ bởi Entity Framework Core (EF Core) với các Entity C# chuẩn mực.

```mermaid
erDiagram
    USERS ||--o{ WEDDING_EVENTS : host
    USERS {
        uuid id PK
        varchar email UK
        varchar password_hash
        varchar full_name
        varchar role
        timestamp created_at
    }

    WEDDING_EVENTS ||--|{ GUESTS : contains
    WEDDING_EVENTS ||--|{ TABLES : has
    WEDDING_EVENTS ||--o| WEDDING_PAGES : renders
    WEDDING_EVENTS {
        uuid id PK
        uuid host_id FK
        varchar event_title
        varchar groom_name
        varchar bride_name
        timestamp wedding_date
        varchar venue_address
        timestamp created_at
    }

    WEDDING_PAGES {
        uuid id PK
        uuid wedding_event_id FK
        varchar template_code
        jsonb page_config
        boolean is_published
    }

    GUESTS ||--o| SEATING_ASSIGNMENTS : occupies
    GUESTS ||--o{ GIFTS : sends
    GUESTS {
        uuid id PK
        uuid wedding_event_id FK
        varchar full_name
        varchar phone
        varchar guest_group
        varchar token_code UK
        varchar rsvp_status
        int companion_count
        varchar dietary_notes
        varchar checkin_status
        timestamp checkin_time
    }

    TABLES ||--o{ SEATING_ASSIGNMENTS : places
    TABLES {
        uuid id PK
        uuid wedding_event_id FK
        varchar table_name
        int capacity
        int table_order
    }

    SEATING_ASSIGNMENTS {
        uuid id PK
        uuid table_id FK
        uuid guest_id FK
        int seat_number
    }

    GIFTS {
        uuid id PK
        uuid wedding_event_id FK
        uuid guest_id FK
        decimal amount
        text wish_message
        varchar payment_reference
        timestamp created_at
    }
```

---

## 6. Biểu Đồ Trạng Thái: Vòng Đời RSVP & Check-in Khách Mời (State Machine Diagram)

```mermaid
stateDiagram-v2
    [*] --> DaMoi: Chủ tiệc nhập danh sách & sinh link token (.NET)
    
    DaMoi --> RSVP_ThamDu: Khách xác nhận RSVP (CÓ)
    DaMoi --> RSVP_TuChoi: Khách xác nhận RSVP (KHÔNG)
    DaMoi --> ChoPhanHoi: Gần tới hạn chót chưa phản hồi

    ChoPhanHoi --> RSVP_ThamDu: Cập nhật thủ công / Nhắc nhở
    ChoPhanHoi --> RSVP_TuChoi: Đánh dấu không tham dự

    RSVP_ThamDu --> DaXepBan: Chủ tiệc kéo thả xếp vị trí bàn ăn (React Web)
    DaXepBan --> DaCheckIn: Lễ tân quét mã QR bằng App React Native
    
    RSVP_TuChoi --> [*]
    DaCheckIn --> HoanTat: Kết thúc tiệc cưới, AI Gemini gửi thư cảm ơn
    HoanTat --> [*]
```
