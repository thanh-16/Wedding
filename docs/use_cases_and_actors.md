# InviteMe – Tài Liệu Đặc Tả Actor & Use Case Chi Tiết (Use Case & Actor Specification)

> **Dự án**: InviteMe (Nền tảng thiệp cưới điện tử & Quản lý khách mời đám cưới)  
> **Mã dự án**: IVM  
> **Phiên bản tài liệu**: 1.0.0  
> **Ngày lập**: 27/07/2026  
> **Trạng thái**: Hoàn thiện / Đã phê duyệt  

---

## 1. Tổng Quan & Phạm Vi Hệ Thống (System Overview & Scope)

Tài liệu này quy định chi tiết danh mục **Tác nhân (Actors)** và các **Trường hợp sử dụng (Use Cases - UCs)** cho hệ thống **InviteMe (IVM)**. Hệ thống là một giải pháp SaaS mobile-first hỗ trợ cặp đôi quản lý đám cưới toàn diện, từ thiết kế thiệp điện tử, gửi link cá nhân hóa tokenized, theo dõi RSVP thời gian thực, xếp bàn ăn drag-and-drop, đón khách check-in bằng mã QR tại nhà hàng, sổ mừng cưới điện tử qua VietQR, đến tạo lời chúc/lời cảm ơn bằng AI.

---

## 2. Danh Mục Tác Nhân Hệ Thống (Actor Catalog)

Hệ thống InviteMe bao gồm 4 Tác nhân con người (Human Actors) và 2 Tác nhân hệ thống/bên thứ ba (System/External Actors):

```mermaid
mindmap
  root((Tác nhân InviteMe))
    Tác nhân Con người
      Couple Host (Cô dâu & Chú rể)
      Wedding Guest (Khách mời)
      Reception Staff (Nhân viên đón tiếp)
      Platform Admin (Quản trị viên)
    Tác nhân Hệ thống & Bên thứ ba
      AI Assistant (Google Gemini LLM)
      Banking Gateway (VietQR / PayOS)
```

### 2.1 Chi Tiết Tác Nhân (Actor Details)

| Mã Actor | Tên Actor | Loại Actor | Mô Tả Vai Trò | Mục Tiêu Chính (Key Goals) |
| :--- | :--- | :--- | :--- | :--- |
| **ACT-01** | **Couple (Host)** | Primary (Human) | Cô dâu và Chú rể - Người sở hữu & quản lý sự kiện đám cưới. | Khởi tạo trang thiệp, quản lý danh sách khách, xếp bàn ăn, theo dõi RSVP thời gian thực, xem sổ mừng cưới. |
| **ACT-02** | **Wedding Guest** | Primary (Human) | Khách mời (họ hàng, bạn bè, đồng nghiệp) nhận được thiệp. | Xem thiệp cá nhân hóa, phản hồi RSVP (+người đi kèm), xem bản đồ/lịch trình, quét VietQR gửi quà mừng & lời chúc, check-in tại sảnh. |
| **ACT-03** | **Reception Staff** | Primary (Human) | Lễ tân / Nhân viên nhà hàng hỗ trợ ngày cưới tại sảnh đón khách. | Quét mã QR Pass Ticket trên điện thoại khách, tra cứu vị trí bàn ăn, đăng ký khách vãng lai (walk-in). |
| **ACT-04** | **Platform Admin** | Primary (Human) | Quản trị viên hệ thống nền tảng InviteMe. | Quản lý tài khoản người dùng, gói dịch vụ (subscription), mẫu thiệp (templates), giám sát an toàn & hiệu năng hệ thống. |
| **ACT-05** | **AI Assistant** | Secondary (System) | Module tích hợp Google Gemini LLM API. | Tự động sinh văn bản thiệp cưới và lời cảm ơn cá nhân hóa dựa trên ngữ cảnh và tông giọng (Formal, Intimate, Funny). |
| **ACT-06** | **Banking Gateway** | External (System) | Cổng thanh toán / Mã QR ngân hàng (VietQR / PayOS API). | Tạo chuỗi payload VietQR động, gửi Webhook xác nhận giao dịch mừng cưới vào sổ mừng của Host. |

---

## 3. Sơ Đồ Tổng Quan Use Case (System Use Case Diagram)

```mermaid
flowchart LR
    subgraph Actors["Danh Mục Tác Nhân"]
        ACT1["ACT-01: Couple (Host)"]
        ACT2["ACT-02: Wedding Guest"]
        ACT3["ACT-03: Reception Staff"]
        ACT4["ACT-04: Platform Admin"]
        ACT5["ACT-05: AI Assistant"]
        ACT6["ACT-06: Banking Gateway"]
    end

    subgraph SystemBoundary["InviteMe System Boundary"]
        subgraph Mod1["Phân Hệ 1: Thiệp Cưới Điện Tử"]
            UC01["UC-01: Chọn & Tùy Biến Mẫu Thiệp"]
            UC02["UC-02: Xuất Bản Trang Thiệp Cưới"]
        end

        subgraph Mod2["Phân Hệ 2: Quản Lý Khách & Tokenized Link"]
            UC03["UC-03: Nhập & Quản Lý Danh Sách Khách"]
            UC04["UC-04: Sinh Link Cá Nhân & QR Pass Ticket"]
        end

        subgraph Mod3["Phân Hệ 3: RSVP Engine & Headcount Dashboard"]
            UC05["UC-05: Truy Cập Thiệp Cá Nhân Phía Khách"]
            UC06["UC-06: Xác Nhận RSVP & Đi Kèm"]
            UC07["UC-07: Theo Dõi Dashboard RSVP Realtime"]
            UC08["UC-08: Tự Động Gửi Nhắc Nhở RSVP"]
        end

        subgraph Mod4["Phân Hệ 4: Xếp Bàn Drag-and-Drop"]
            UC09["UC-09: Thiết Lập Sơ Đồ Nhà Hàng & Bàn Ăn"]
            UC10["UC-10: Kéo Thả Xếp Vị Trí Cho Khách"]
        end

        subgraph Mod5["Phân Hệ 5: Đón Khách Ngày Cưới & Sổ Mừng"]
            UC11["UC-11: Quét Mã QR Check-in Tại Sảnh"]
            UC12["UC-12: Tra Cứu Bàn Ăn Cho Khách"]
            UC13["UC-13: Tiếp Nhận & Xếp Bàn Khách Vãng Lai"]
            UC14["UC-14: Gửi Quà Mừng VietQR & Lời Chúc"]
            UC15["UC-15: Quản Lý Sổ Mừng Cưới & Xuất Báo Cáo"]
        end

        subgraph Mod6["Phân Hệ 6: AI & Quản Trị Hệ Thống"]
            UC16["UC-16: Gợi Ý Văn Bản Thiệp & Lời Cảm Ơn AI"]
            UC17["UC-17: Quản Trị Hệ Thống & Gói Cước"]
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
    ACT6 --> UC14

    ACT4 --> UC17
```

---

## 4. Bảng Trách Nhiệm Tác Nhân Với Use Case (Actor-to-Use-Case Matrix)

| Mã Use Case | Tên Use Case | ACT-01 (Host) | ACT-02 (Guest) | ACT-03 (Staff) | ACT-04 (Admin) | ACT-05 (AI) | ACT-06 (Bank) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **UC-01** | Chọn & Tùy Biến Mẫu Thiệp | **Chính** | | | | | |
| **UC-02** | Xuất Bản Trang Thiệp Cưới | **Chính** | | | | | |
| **UC-03** | Nhập & Quản Lý Danh Sách Khách | **Chính** | | | | | |
| **UC-04** | Sinh Link Cá Nhân & QR Pass Ticket | **Chính** | | | | | |
| **UC-05** | Truy Cập Thiệp Cá Nhân Phía Khách | | **Chính** | | | | |
| **UC-06** | Xác Nhận RSVP & Đi Kèm | Phụ | **Chính** | | | | |
| **UC-07** | Theo Dõi Dashboard RSVP Realtime | **Chính** | | | | | |
| **UC-08** | Tự Động Gửi Nhắc Nhở RSVP | Phụ | Nhận | | | | |
| **UC-09** | Thiết Lập Sơ Đồ Bàn Ăn | **Chính** | | | | | |
| **UC-10** | Kéo Thả Xếp Vị Trí Cho Khách | **Chính** | | | | | |
| **UC-11** | Quét Mã QR Check-in Tại Sảnh | Phụ | Phụ | **Chính** | | | |
| **UC-12** | Tra Cứu Bàn Ăn Cho Khách | | Phụ | **Chính** | | | |
| **UC-13** | Xếp Bàn Khách Vãng Lai | Phụ | Phụ | **Chính** | | | |
| **UC-14** | Gửi Quà VietQR & Lời Chúc | | **Chính** | | | | **Hỗ trợ** |
| **UC-15** | Quản Lý Sổ Mừng & Xuất Báo Cáo | **Chính** | | | | | |
| **UC-16** | Gợi Ý Văn Bản Thiệp & Lời Cảm Ơn AI | **Chính** | | | | **Hỗ trợ** | |
| **UC-17** | Quản Trị Hệ Thống & Gói Cước | | | | **Chính** | | |

---

## 5. Đặc Tả Chi Tiết Các Use Case (Detailed Use Case Specifications)

---

### 5.1 Phân Hệ 1: Thiệp Cưới Điện Tử (Wedding Invitation Customization)

#### UC-01: Chọn & Tùy Biến Mẫu Thiệp (Select & Customize Wedding Web Template)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Cho phép cặp đôi lựa chọn template giao diện web thiệp cưới và tùy chỉnh nội dung, hình ảnh, câu chuyện tình yêu, bản đồ vị trí.
- **Tiền điều kiện (Preconditions)**: Host đã đăng nhập hệ thống thành công và có sự kiện tiệc cưới đang hoạt động.
- **Hậu điều kiện (Postconditions)**: Cấu hình trang thiệp cưới được lưu vào cơ sở dữ liệu (`WEDDING_PAGES.page_config`).
- **Luồng sự kiện chính (Main Flow)**:
  1. Host truy cập tính năng "Thiết kế Thiệp cưới" trên Dashboard.
  2. Hệ thống hiển thị Thư viện Template (Classic, Modern, Minimalist, Rustic).
  3. Host chọn 1 template ưa thích.
  4. Hệ thống tải trình chỉnh sửa giao diện trực quan (WYSIWYG Editor).
  5. Host tải lên ảnh Banner Hero, Album ảnh cưới, thông tin Chú rể & Cô dâu, dòng thời gian Love Story, thời gian & địa điểm tổ chức.
  6. Host nhấn "Lưu bản nháp" hoặc "Xem trước (Preview)".
  7. Hệ thống xác thực dữ liệu và lưu cấu hình JSONB vào PostgreSQL.
- **Luồng ngoại lệ / Thay thế (Alternative / Exception Flows)**:
  - *5a. Ảnh vượt quá dung lượng cho phép (> 10MB)*: Hệ thống hiển thị thông báo lỗi và yêu cầu nén ảnh hoặc chọn lại.
  - *7a. Lỗi kết nối mạng khi lưu*: Hệ thống lưu bản tạm local trên trình duyệt và thông báo thử lại.

---

#### UC-02: Xuất Bản Trang Thiệp Cưới (Publish Wedding Invitation Page)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Công khai trang thiệp cưới ra internet dưới định dạng tên miền dạng `inviteme.app/e/{slug}`.
- **Tiền điều kiện**: Thiệp cưới đã điền đầy đủ các thông tin bắt buộc (Tên Chú rể/Cô dâu, Ngày cưới, Địa điểm).
- **Hậu điều kiện**: Trang thiệp chuyển trạng thái `is_published = true`, sẵn sàng cho khách truy cập.
- **Luồng sự kiện chính**:
  1. Host nhấn nút "Xuất bản thiệp (Publish)" trên thanh công cụ.
  2. Hệ thống kiểm tra các trường dữ liệu bắt buộc.
  3. Hệ thống sinh đường dẫn công khai (Public URL) và cập nhật CDN Next.js.
  4. Hệ thống thông báo xuất bản thành công kèm đường dẫn liên kết công khai.

---

### 5.2 Phân Hệ 2: Quản Lý Khách & Tokenized Link Engine

#### UC-03: Nhập & Quản Lý Danh Sách Khách (Import & Manage Guest List)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Quản lý danh sách khách mời, phân nhóm (Nhà trai, Nhà gái, Bạn cấp 3, Đồng nghiệp...) và nhập dữ liệu hàng loạt từ Excel/CSV.
- **Tiền điều kiện**: Host đã tạo sự kiện cưới.
- **Hậu điều kiện**: Danh sách bản ghi khách mời được lưu vào bảng `GUESTS`.
- **Luồng sự kiện chính**:
  1. Host truy cập menu "Quản lý Khách mời".
  2. Host chọn "Nhập từ file Excel/CSV" hoặc "Thêm khách thủ công".
  3. Nếu nhập Excel: Host tải file theo định dạng mẫu (Họ tên, SĐT, Email, Nhóm khách, Số người đi kèm tối đa).
  4. Hệ thống đọc file, validate định dạng SĐT và các trường dữ liệu.
  5. Hệ thống hiển thị bản xem trước danh sách chuẩn bị nhập.
  6. Host xác nhận "Đồng ý nhập".
  7. Hệ thống tạo các bản ghi `GUESTS` trong cơ sở dữ liệu.
- **Luồng ngoại lệ / Thay thế**:
  - *4a. File Excel bị sai cấu trúc cột*: Hệ thống chỉ ra dòng bị lỗi và hủy quá trình nhập để Host chỉnh sửa.

---

#### UC-04: Sinh Link Cá Nhân & QR Pass Ticket (Generate Tokenized Guest Links & QR Pass Tickets)
- **Tác nhân chính**: ACT-01 (Couple Host), Hệ thống (Tự động)
- **Mục đích**: Tự động sinh một mã Token an toàn (SHA-256 entropy) duy nhất cho mỗi khách mời để gắn vào URL thiệp cá nhân và mã QR Check-in.
- **Tiền điều kiện**: Bản ghi khách mời đã được khởi tạo trong hệ thống.
- **Hậu điều kiện**: Mỗi khách mời có `token_code` duy nhất dạng `https://inviteme.app/e/wedding-2026?token=a8f9c1...` và mã QR tương ứng.
- **Luồng sự kiện chính**:
  1. Khi danh sách khách được lưu, Service `Auth & Token Service` của Spring Boot tự động kích hoạt.
  2. Hệ thống sinh mã UUID/SHA-256 ngẫu nhiên 256-bit không thể đoán trước cho từng khách.
  3. Hệ thống mã hóa thông tin vé thành chuỗi QR Ticket (`TICKET-{GUEST_ID}-{HASH}`).
  4. Host có thể xem, sao chép liên kết cá nhân hóa hoặc xuất mã QR để gửi qua Zalo/Messenger/SMS.

---

### 5.3 Phân Hệ 3: RSVP Engine & Headcount Dashboard

#### UC-05: Truy Cập Thiệp Cá Nhân Phía Khách (Open Personal Invitation)
- **Tác nhân chính**: ACT-02 (Wedding Guest)
- **Mục đích**: Khách mở liên kết thiệp cá nhân hóa để xem thiệp, lịch trình và tên của chính mình.
- **Tiền điều kiện**: Khách nhận được link chứa tham số `?token=...`.
- **Hậu điều kiện**: Hệ thống ghi nhận lượt mở thiệp và hiển thị đúng tên khách mời cùng giới hạn người đi kèm.
- **Luồng sự kiện chính**:
  1. Khách click vào link thiệp cá nhân trên Zalo/Messenger.
  2. Next.js Guest App gửi yêu cầu xác thực Token tới Spring Boot Backend (`GET /api/v1/invitations/view?token=...`).
  3. Backend kiểm tra Token trong Redis Cache (nếu miss thì tra cứu PostgreSQL).
  4. Token hợp lệ ➔ Trả về dữ liệu thiệp đã cá nhân hóa: "Mời anh [Nguyễn Văn A] và [1] người đi kèm".
  5. Giao diện mobile hiển thị thiệp cưới mượt mà dưới 1.5 giây.
- **Luồng ngoại lệ**:
  - *3a. Token không tồn tại hoặc bị hỏng*: Hệ thống hiển thị trang thông báo thiệp công khai chung (General Invitation) mà không hiển thị thông tin RSVP cá nhân.

---

#### UC-06: Xác Nhận RSVP & Đi Kèm (Submit RSVP & Companion Details)
- **Tác nhân chính**: ACT-02 (Wedding Guest)
- **Phụ trách liên quan**: ACT-01 (Host nhận thông báo)
- **Mục đích**: Khách phản hồi khả năng tham dự, số người đi kèm (+1), yêu cầu ăn uống đặc biệt (ăn chay, dị ứng hải sản).
- **Tiền điều kiện**: Khách đang ở trang thiệp cá nhân hóa hợp lệ.
- **Hậu điều kiện**: Trạng thái RSVP trong DB cập nhật (`ATTENDING` / `DECLINED` / `UNDECIDED`), số lượng khách tham dự được tính toán lại.
- **Luồng sự kiện chính**:
  1. Khách cuộn xuống phần "Xác nhận tham dự (RSVP)".
  2. Khách chọn trạng thái: "Sẽ tham dự" / "Rất tiếc không thể đến".
  3. Nếu tham dự: Khách chọn số người đi kèm (tối đa theo hạn mức Host cho phép) và nhập ghi chú ăn uống/lời nhắn.
  4. Khách nhấn "Gửi phản hồi".
  5. Hệ thống cập nhật bảng `GUESTS` (`rsvp_status`, `companion_count`, `dietary_notes`).
  6. Hệ thống kích hoạt tin nhắn WebSocket bắn về Dashboard của Host.
  7. Khách nhận được Mã QR Pass Ticket làm vé vào cửa ngày cưới.

---

#### UC-07: Theo Dõi Dashboard RSVP Realtime (View Live RSVP & Headcount Dashboard)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Host theo dõi số lượng khách xác nhận tham dự thời gian thực, tổng số suất ăn, phân tích theo từng nhóm khách.
- **Tiền điều kiện**: Host đã đăng nhập vào Console điều khiển.
- **Hậu điều kiện**: Bảng biểu dashboard hiển thị chính xác tổng số khách đồng ý, từ chối, chưa phản hồi.
- **Luồng sự kiện chính**:
  1. Host mở tab "Thống kê RSVP & Khách mời".
  2. Hệ thống hiển thị các widget: Tổng số khách, Tỷ lệ xác nhận (%), Tổng số suất ăn dự kiến (bao gồm đi kèm), Số khách dị ứng/ăn chay.
  3. Khi có bất kỳ khách nào submit RSVP (UC-06), kết nối WebSocket (STOMP) tự động đẩy dữ liệu mới về Dashboard mà không cần F5 lại trang.

---

#### UC-08: Tự Động Gửi Nhắc Nhở RSVP (Send Automated RSVP Reminders)
- **Tác nhân chính**: Hệ thống (Tự động), ACT-01 (Host kích hoạt)
- **Tác nhân nhận**: ACT-02 (Wedding Guest)
- **Mục đích**: Gửi tin nhắn nhắc nhở tự động qua Zalo/SMS/Email cho những khách sắp hết hạn RSVP mà chưa phản hồi.
- **Tiền điều kiện**: Đã thiết lập ngày hạn chót RSVP (RSVP Deadline) trong cấu hình sự kiện.
- **Luồng sự kiện chính**:
  1. Đến ngày hẹn trước deadline (ví dụ: 3 ngày trước hạn chót), Job định kỳ (Cron Job) kiểm tra danh sách `GUESTS` có `rsvp_status = PENDING`.
  2. Hệ thống tạo danh sách nhắc nhở và gửi thông báo đề xuất cho Host xác nhận.
  3. Host nhấn "Phê duyệt gửi nhắc nhở".
  4. Hệ thống gửi tin nhắn đính kèm link cá nhân hóa tới danh sách khách chưa RSVP.

---

### 5.4 Phân Hệ 4: Xếp Bàn Drag-and-Drop (Dynamic Seating Chart)

#### UC-09: Thiết Lập Sơ Đồ Nhà Hàng & Bàn Ăn (Define Venue Layout & Table Setup)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Khai báo sơ đồ mặt bằng sảnh tiệc, tạo danh sách bàn ăn (bàn tròn 10 người, bàn dài, vị trí sân khấu).
- **Tiền điều kiện**: Sự kiện cưới đã được khởi tạo.
- **Hậu điều kiện**: Thông tin các bàn ăn được lưu vào bảng `TABLES`.
- **Luồng sự kiện chính**:
  1. Host mở tính năng "Sơ đồ bàn ăn (Seating Chart)".
  2. Host thêm bàn mới: Đặt tên bàn (Ví dụ: "Bàn 1 - Bạn Cấp 3", "Bàn VIP Họ Ngoại"), chọn loại bàn và sức chứa (ví dụ: 10 ghế).
  3. Hệ thống tạo các ô bàn ăn trên lưới thiết kế sơ đồ sảnh.

---

#### UC-10: Kéo Thả Xếp Vị Trí Cho Khách (Assign Guests to Tables via Drag-and-Drop)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Kéo thả danh sách khách đã xác nhận RSVP vào từng bàn ăn trực quan, cảnh báo quá tải hoặc xung đột ăn uống.
- **Tiền điều kiện**: Đã tạo bàn ăn (UC-09) và có danh sách khách RSVP (UC-06).
- **Hậu điều kiện**: Ghi nhận gán vị trí lưu vào bảng `SEATING_ASSIGNMENTS`.
- **Luồng sự kiện chính**:
  1. Host mở giao diện Kéo thả sơ đồ bàn (Next.js + Dnd-Kit).
  2. Cột bên trái hiển thị danh sách "Khách chưa xếp bàn" (chỉ lọc những khách có `rsvp_status = ATTENDING`).
  3. Host kéo tên khách (hoặc nhóm khách) thả vào bàn ăn tương ứng.
  4. Hệ thống tính toán tổng số ghế đã xếp / tổng sức chứa bàn thời gian thực.
  5. Nếu phù hợp, hệ thống lưu tự động vị trí ghế (`seat_number`).
- **Luồng ngoại lệ / Thay thế**:
  - *4a. Quá tải sức chứa bàn (Over-capacity)*: Bàn tròn 10 ghế nhưng kéo 12 khách vào ➔ Hệ thống đổi màu đỏ bàn ăn và hiển thị cảnh báo "Bàn bị quá 2 ghế!".
  - *4b. Cảnh báo ghi chú ăn uống*: Khách có ghi chú "Dị ứng hải sản" được kéo vào bàn menu hải sản ➔ Hệ thống hiển thị icon cảnh báo đặc biệt trên đầu tên khách.

---

### 5.5 Phân Hệ 5: Đón Khách Ngày Cưới & Sổ Mừng (Day-Of Venue Operations & Digital Gift)

#### UC-11: Quét Mã QR Check-in Tại Sảnh (Scan Guest QR Pass Ticket at Reception Entry)
- **Tác nhân chính**: ACT-03 (Reception Staff)
- **Tác nhân hỗ trợ**: ACT-02 (Wedding Guest), ACT-01 (Host)
- **Mục đích**: Nhân viên lễ tân quét mã QR trên điện thoại khách khi tới sảnh để hoàn tất thủ tục điểm danh dưới 1 giây và hiển thị số bàn.
- **Tiền điều kiện**: Khách có mã QR Pass Ticket trên màn hình điện thoại; Nhân viên sử dụng PWA Scanner đã đăng nhập quyền lễ tân.
- **Hậu điều kiện**: Bản ghi `GUESTS` chuyển `checkin_status = CHECKED_IN`, lưu giờ `checkin_time`, bắn WebSocket realtime về Dashboard của Host.
- **Luồng sự kiện chính**:
  1. Khách đưa mã QR Pass Ticket trên điện thoại cho Lễ tân.
  2. Lễ tân đưa camera PWA Scanner quét mã QR.
  3. App PWA gửi request check-in `POST /api/v1/checkin/scan` về Spring Boot Backend.
  4. Backend kiểm tra mã Ticket trong DB:
     - Xác nhận khách hợp lệ và đã RSVP.
     - Cập nhật trạng thái check-in.
     - Truy vấn tên bàn ăn đã xếp (`TABLES.table_name`).
  5. Màn hình App Lễ tân bật xanh lá, hiển thị lớn: **"Hợp lệ - Bàn 5: Bạn Cấp 3 (Chú Rể)"**.
  6. Backend phát tin nhắn WebSocket tới Console của Host: Thông báo khách vừa cập bến.
  7. Lễ tân chào mừng và hướng dẫn khách di chuyển tới Bàn 5.
- **Luồng ngoại lệ / Thay thế**:
  - *4a. Mã QR đã được quét trước đó (Trùng lặp check-in)*: App hiển thị cảnh báo màu vàng: "Cảnh báo: Khách này đã check-in lúc 18:15!".
  - *4b. Mã QR không hợp lệ / Sai sự kiện*: App hiển thị màn hình đỏ: "Mã không hợp lệ!".

---

#### UC-12: Tra Cứu Bàn Ăn Cho Khách (Lookup Guest Assigned Table & Seat)
- **Tác nhân chính**: ACT-03 (Reception Staff)
- **Mục đích**: Tra cứu nhanh tên bàn ăn theo tên hoặc số điện thoại của khách trong trường hợp khách không mang theo điện thoại / không có mã QR.
- **Tiền điều kiện**: Khách đã có tên trong danh sách sự kiện.
- **Luồng sự kiện chính**:
  1. Khách đọc Họ tên hoặc 4 số cuối SĐT cho Lễ tân.
  2. Lễ tân gõ vào ô tìm kiếm nhanh trên App Scanner.
  3. Hệ thống trả về kết quả khớp: Tên khách, Nhóm khách, Trạng thái RSVP và Tên bàn ăn tương ứng.
  4. Lễ tân nhấn nút "Xác nhận điểm danh thủ công (Manual Check-in)".

---

#### UC-13: Tiếp Nhận & Xếp Bàn Khách Vãng Lai (Register & Seat Walk-in Guest)
- **Tác nhân chính**: ACT-03 (Reception Staff)
- **Mục đích**: Đăng ký thông tin cho khách phát sinh ngoài danh sách (khách vãng lai, người thân đi cùng ngoài dự kiến) ngay tại sảnh tiệc.
- **Tiền điều kiện**: Lễ tân quét QR không thấy trong hệ thống hoặc khách thông báo là khách mời phát sinh.
- **Luồng sự kiện chính**:
  1. Lễ tân chọn chức năng "Thêm khách vãng lai (Walk-in Guest)".
  2. Lễ tân nhập: Họ tên khách, Nhóm thuộc về (Nhà trai/Nhà gái), Số người đi kèm.
  3. Lễ tân chọn bàn ăn còn trống ghế dự phòng.
  4. Hệ thống tạo bản ghi khách vãng lai mới và cập nhật tức thì vào sơ đồ bàn ăn cũng như bảng thống kê của Host qua WebSocket.

---

#### UC-14: Gửi Quà Mừng VietQR & Lời Chúc (Send Digital Gift & Write Wish Note via VietQR)
- **Tác nhân chính**: ACT-02 (Wedding Guest)
- **Tác nhân hỗ trợ**: ACT-06 (Banking Gateway VietQR/PayOS)
- **Mục đích**: Khách chuyển tiền mừng cưới trực tiếp vào tài khoản Host bằng cách quét mã VietQR động trên thiệp và gửi lời chúc mừng điện tử.
- **Tiền điều kiện**: Host đã cấu hình thông tin ngân hàng (Số tài khoản, Tên ngân hàng, Tên chủ tài khoản); Khách truy cập vào mục "Gửi quà mừng".
- **Hậu điều kiện**: Ghi nhận số tiền mừng và lời chúc vào sổ mừng cưới (`GIFTS`), đồng thời phát thông báo mừng cưới.
- **Luồng sự kiện chính**:
  1. Khách truy cập mục "Sổ mừng cưới & Lời chúc" trên trang thiệp.
  2. Khách nhập số tiền mừng (hoặc chọn các mức gợi ý: 500k, 1M, 2M) và viết câu chúc mừng.
  3. Hệ thống gọi `GiftService` kết nối VietQR API tạo mã QR chuyển tiền động (đã mã hóa nội dung chuyển khoản chứa `GUEST_ID`).
  4. Màn hình thiệp hiển thị mã VietQR động.
  5. Khách mở App Ngân hàng (MBBank, Vietcombank, Techcombank...), quét mã VietQR và hoàn tất chuyển tiền.
  6. Ngân hàng gửi Webhook callback về hệ thống InviteMe xác nhận thanh toán thành công.
  7. Hệ thống lưu bản ghi vào bảng `GIFTS` và hiển thị lời chúc của khách lên "Mảng tường mừng cưới (Wish Wall)".
- **Luồng ngoại lệ / Thay thế**:
  - *6a. Không nhận được Webhook callback ngân hàng (Do nghẽn mạng)*: Khách vẫn có thể gửi lời chúc kèm hình ảnh chụp màn hình chuyển khoản thủ công để Host xác nhận sau.

---

#### UC-15: Quản Lý Sổ Mừng Cưới & Xuất Báo Cáo (Manage Digital Gift Ledger & Export Financial Data)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Mục đích**: Host xem danh sách tiền mừng cưới, đọc các lời chúc và xuất file Excel thống kê tài chính sau đám cưới.
- **Tiền điều kiện**: Đã có lượt mừng cưới từ khách.
- **Hậu điều kiện**: File báo cáo thống kê tiền mừng (.xlsx) được tải xuống thiết bị của Host.
- **Luồng sự kiện chính**:
  1. Host vào mục "Sổ mừng cưới & Lời chúc" trên Dashboard quản trị.
  2. Hệ thống hiển thị: Tổng số tiền mừng nhận được qua QR, danh sách chi tiết theo từng khách, nội dung lời chúc.
  3. Host có thể lọc theo nhóm khách (Họ hàng, Bạn bè) hoặc trạng thái.
  4. Host nhấn "Xuất báo cáo Excel".
  5. Hệ thống sinh file Excel bảo mật chứa đầy đủ thông tin thu mừng cưới để Host lưu trữ.

---

### 5.6 Phân Hệ 6: AI Content Assistant & Quản Trị Hệ Thống

#### UC-16: Gợi Ý Văn Bản Thiệp & Lời Cảm Ơn AI (Generate Invitation Wording & Thank-You Notes via AI)
- **Tác nhân chính**: ACT-01 (Couple Host)
- **Tác nhân hỗ trợ**: ACT-05 (AI Assistant - Google Gemini API)
- **Mục đích**: Sử dụng Trí tuệ nhân tạo (LLM) để sinh tự động nội dung lời mời thiệp cưới hoặc viết thư cảm ơn riêng cho từng khách sau tiệc cưới theo tông giọng tùy chọn.
- **Tiền điều kiện**: Host cần gợi ý nội dung chữ cho thiệp hoặc cá nhân hóa lời cảm ơn.
- **Hậu điều kiện**: Văn bản được tạo ra bởi Gemini AI hiển thị trên trình biên soạn để Host chỉnh sửa/sử dụng.
- **Luồng sự kiện chính**:
  1. Host mở công cụ "AI Wording Assistant".
  2. Host chọn mục đích: "Tạo lời mời thiệp" hoặc "Tạo thư cảm ơn sau cưới".
  3. Host chọn tông giọng văn phong:
     - *Trang trọng, chuẩn mực (Formal)*: Dành cho người lớn tuổi, họ hàng.
     - *Ấm áp, thân mật (Intimate/Warm)*: Dành cho bạn bè thân thiết.
     - *Hài hước, vui nhộn (Funny/Playful)*: Dành cho bạn trẻ, đồng nghiệp.
  4. Hệ thống gửi Prompt đã đóng gói kèm bối cảnh tới Google Gemini API (`AIService`).
  5. Gemini API xử lý và phản hồi đoạn văn bản được tạo tự động.
  6. Hệ thống hiển thị kết quả cho Host. Host có thể nhấn "Tạo lại (Regenerate)" hoặc "Chèn vào thiệp".
- **Luồng ngoại lệ / Thay thế**:
  - *5a. Gemini API phản hồi chậm hoặc bị giới hạn Rate Limit*: Hệ thống bắt ngoại lệ Timeout (sau 5 giây) và trả về danh sách các mẫu văn bản chuẩn bị sẵn (Fallback Templates) để không làm gián đoạn trải nghiệm của Host.

---

#### UC-17: Quản Trị Hệ Thống & Gói Cước (Platform Administration & System Monitoring)
- **Tác nhân chính**: ACT-04 (Platform Admin)
- **Mục đích**: Quản trị tài khoản người dùng, giám sát các gói cước đám cưới, quản lý kho template thiệp và theo dõi nhật ký hệ thống.
- **Tiền điều kiện**: Admin đăng nhập tài khoản quản trị hệ thống thành công.
- **Hậu điều kiện**: Các thay đổi hệ thống được lưu vết vào Audit Logs.
- **Luồng sự kiện chính**:
  1. Admin truy cập Portal Quản trị (`/admin`).
  2. Admin xem dashboard tổng quan: Số lượng sự kiện cưới đang hoạt động, lượng truy cập khách hàng ngày, trạng thái hạ tầng Redis/PostgreSQL.
  3. Admin quản lý các mẫu thiệp (Template Gallery): Thêm template mới, bật/tắt mẫu thiệp.
  4. Admin tra cứu nhật ký hệ thống (Audit Logs) và khắc phục các sự cố vận hành nếu có.

---

## 6. Ma Trận Ràng Buộc & Yêu Cầu Phi Chức Năng (Non-Functional Requirements Traceability)

| Mã Use Case | Yêu Cầu Phi Chức Năng (NFR) Liên Quan | Chi Tiết Chỉ Số Kiểm Trụ (SLA / Metric) |
| :--- | :--- | :--- |
| **UC-05** (Mở Thiệp Khách) | **NFR-1**: Hiệu năng tải trang Mobile | Thời gian tải trang hiển thị thiệp trên mạng 3G/4G phải `< 1.5s`. |
| **UC-06** (Xác Nhận RSVP) | **NFR-5**: An toàn & Bảo mật Token | Token dài 256-bit SHA-256 không thể đoán mò, tránh lọt thông tin khách. |
| **UC-07, UC-11** (Check-in & Dashboard) | **NFR-3**: Độ trễ Realtime WebSocket | Độ trễ truyền tin nhắn check-in từ camera lễ tân tới Dashboard `< 300ms`. |
| **UC-11** (Quét QR Check-in) | **NFR-2**: Khả năng chịu tải đồng thời | Hệ thống chịu tải tới `500 concurrent users` trong giờ cao điểm check-in tại tiệc cưới. |
| **UC-14** (Chuyển Quà VietQR) | **NFR-6**: Phân lập Dữ liệu Tài chính | Giao dịch tiền mừng thực hiện trực tiếp giữa ngân hàng khách & Host qua chuẩn VietQR, InviteMe chỉ ghi nhận callback. |

---

## 7. Tổng Kết & Hướng Dẫn Sử Dụng (Conclusion & Traceability Summary)

Tài liệu Đặc tả Actor & Use Case này đã định nghĩa toàn bộ **6 Phân hệ**, **6 Actors**, và **17 Use Cases** cốt lõi của nền tảng **InviteMe**. Tài liệu này làm căn cứ chính xác để:
1. Đội ngũ Lập trình viên Backend (Spring Boot) & Frontend (Next.js) xây dựng đúng API Endpoints và UI Components.
2. Khởi tạo các kịch bản kiểm thử tự động (Integration & E2E Testing với JUnit 5 & Playwright).
3. Đánh giá tính khả thi và trình bày trong buổi bảo vệ Đồ án Tốt nghiệp (Capstone Defense).
