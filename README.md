# 💒 InviteMe – Digital Wedding Invitation and Guest Management Platform

> **Mã Đề Tài Capstone**: FA26SE080  
> **Giảng Viên Hướng Dẫn**: Ms. Lê Thị Quỳnh Chi (`chiltq6@fe.edu.vn`)  
> **Bộ Công Nghệ Cốt Lõi**: **.NET 8 (C# Backend API), React (Web App), React Native (Mobile App)**  
> **Chuyên Ngành**: Software Engineering (Kỹ Thuật Phần Mềm) - FPT University  

---

## 📌 Tổng Quan Bộ Tài Liệu Dự Án (Project Documentation Hub)

Dự án **InviteMe (IVM)** được tổ chức thành **2 Phiên Bản Kiến Trúc & Đặc Tả** riêng biệt để đáp ứng chuẩn mực đánh giá Đồ án Tốt nghiệp Capstone và định hướng Thương mại hóa Mở rộng (Enterprise Scaled-Up):

```mermaid
graph TD
    Root["💒 InviteMe Repository Hub (.NET 8 & React)"]
    
    Ver1["📘 Bản 1: Standard Capstone Version\n(Bám chuẩn 100% Hồ sơ đăng ký FA26SE080)"]
    Ver2["🚀 Bản 2: Scaled-Up Enterprise Version\n(Mở rộng thương mại hóa Multi-Tenant & AI)"]

    Root --> Ver1
    Root --> Ver2

    Ver1 --> Doc1_Standard["📄 project_description_standard.md\n(Mô tả dự án chuẩn Capstone .NET)"]
    Ver1 --> Doc2_Standard["📄 use_cases_and_actors_standard.md\n(5 Actors, 17 Use Cases)"]

    Ver2 --> Doc1_ScaledUp["📄 project_description_scaled_up.md\n(Mô tả hệ thống Enterprise .NET Microservices)"]
    Ver2 --> Doc2_ScaledUp["📄 use_cases_and_actors_scaled_up.md\n(8 Actors, 25 Use Cases, React Native Scanner)"]
```

---

## 📂 Danh Mục Tài Liệu Chi Tiết (Document Index)

### 1. 📘 Phiên Bản 1: Chuẩn Đồ Án Capstone FA26SE080 (Standard Capstone Scope)
> Bám sát 100% theo mẫu Đăng ký Đề tài Capstone với GVHD Ms. Lê Thị Quỳnh Chi.

- 📄 **[Mô Tả Dự Án Bản Chuẩn Capstone](docs/project_description_standard.md)**: Phân tích bối cảnh, giải pháp đề xuất, 6 Task Packages và công nghệ cốt lõi (.NET 8 C#, React, React Native, EF Core, VietQR Sandbox, Gemini AI).
- 📄 **[Đặc Tả Actors & Use Cases Bản Chuẩn Capstone](docs/use_cases_and_actors_standard.md)**: Chi tiết 5 Actors (Couple Host, Guest, Reception Staff React Native App, Admin, AI Assistant) và 17 Use Cases cốt lõi.

---

### 2. 🚀 Phiên Bản 2: Mở Rộng Thương Mại Hóa (Scaled-Up Enterprise Version)
> Định vị giải pháp SaaS đa thuê bao (Multi-Tenant) cho tiệc cưới quy mô lớn (> 2.000 khách) & Wedding Planners.

- 📄 **[Mô Tả Dự Án Bản Scaled-Up Enterprise](docs/project_description_scaled_up.md)**: Hạ tầng .NET Enterprise Microservices, RabbitMQ/Kafka, React Native Offline QR Check-in, Zalo ZNS / WhatsApp Notification Hub, Thuật toán AI Auto-Seating Solver và AI Photobooth.
- 📄 **[Đặc Tả Actors & Use Cases Bản Scaled-Up Enterprise](docs/use_cases_and_actors_scaled_up.md)**: Chi tiết 8 Actors (thêm Wedding Planner, Vendor Partner, Notification Bot Gateway) và 25 Use Cases nâng cao.

---

## 🏗 Kiến Trúc Công Nghệ Cốt Lõi (Core Tech Stack)

| Thành Phần | Công Nghệ | Vai Trò |
| :--- | :--- | :--- |
| **Backend Core Service** | **.NET 8 (ASP.NET Core Web API, C# 12)** | RESTful API chuẩn enterprise, phân quyền JWT Bearer, tokenized link engine. |
| **ORM / Data Access** | **Entity Framework Core 8 (EF Core)** | Ánh xạ và quản lý cơ sở dữ liệu PostgreSQL, mã hóa Token SHA-256. |
| **Frontend Web** | **React (TypeScript, TailwindCSS, Dnd-Kit)** | Tải thiệp cá nhân hóa < 1.5s, giao diện quản trị kéo thả xếp bàn ăn. |
| **Mobile Application** | **React Native (Expo / iOS & Android)** | Ứng dụng di động cho Lễ tân quét mã QR check-in tốc độ cao tại sảnh tiệc. |
| **Database & Cache** | **PostgreSQL 16, Redis 7** | Cơ sở dữ liệu quan hệ kết hợp JSONB và cache realtime. |
| **Realtime Sync** | **ASP.NET Core SignalR Hub** | Truyền tin realtime 2 chiều tức thì giữa app React Native và Web React. |
| **Trí Tuệ Nhân Tạo** | **Google Gemini LLM API & Computer Vision** | Soạn thảo văn bản thiệp cưới, thư cảm ơn và nhận diện ảnh Photobooth. |
| **Thanh Toán Mừng Cưới** | **VietQR / PayOS API** | Sinh mã QR quét tiền mừng chuyển thẳng vào tài khoản cặp đôi. |

---

## 🛠 Hướng Dẫn Chạy & Kiểm Thử (Developer Setup)

```bash
# Clone repository
git clone https://github.com/thanh-16/Wedding.git
cd Wedding

# Xem toàn bộ cấu trúc tài liệu trong docs/
ls -la docs/
```
