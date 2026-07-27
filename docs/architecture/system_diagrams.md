# InviteMe – System Architecture & UML Diagrams

This document contains full visual models and technical diagrams for the **InviteMe** Digital Wedding Invitation and Guest Management Platform, designed following the `diagram-generator` standards.

---

## 1. Overall System Architecture Diagram

The high-level container architecture illustrates the separation between Client Web Applications, Next.js Frontend Servers, Spring Boot REST API Core, PostgreSQL, Redis, and External Integrations (Gemini AI, VietQR, WebSockets).

```mermaid
flowchart TB
    subgraph Clients["Client Tier (Web & Mobile)"]
        GuestApp["Guest Mobile Browser\n(Responsive Next.js RSVP Page)"]
        HostConsole["Couple Dashboard Console\n(Next.js + Dnd-Kit Seating)"]
        StaffScanner["Reception Staff App\n(PWA QR Code Scanner)"]
        AdminPortal["Platform Admin Portal\n(Next.js Management)"]
    end

    subgraph CDN_Gateway["Edge Gateway & Network Tier"]
        VercelEdge["Vercel CDN / Edge Network"]
        NginxGateway["Nginx Reverse Proxy / Load Balancer\n(Rate Limiting & SSL Termination)"]
    end

    subgraph ApplicationTier["Backend Application Tier (Spring Boot 3.x)"]
        AuthService["Auth & Token Service\n(Spring Security + JWT / Tokenized Links)"]
        InvitationService["Invitation & Template Service\n(Template Engine & Customization)"]
        RSVPService["RSVP & Headcount Engine\n(Attendance & Companions Sync)"]
        SeatingService["Seating Manager Service\n(Table Grid & Assignment Logic)"]
        CheckInService["Day-Of Check-In Service\n(QR Scanner & WebSocket Publisher)"]
        AIService["AI Wording Assistant Service\n(Gemini API Prompt Adapter)"]
        GiftService["Gift Book Service\n(VietQR Dynamic Payload Generator)"]
    end

    subgraph DataStorage["Data & State Tier"]
        PostgresDB[("PostgreSQL 16\nPrimary Relational Database")]
        RedisCache[("Redis Cache & Pub/Sub\nSession & Realtime Broker")]
    end

    subgraph ExternalServices["Third-Party Integrations"]
        GeminiAPI["Google Gemini LLM API\n(Text Wording Engine)"]
        VietQRApi["VietQR / PayOS Banking API\n(Sandbox Payment Callback)"]
        S3Storage["AWS S3 / Cloudinary\n(Photo Gallery Asset Storage)"]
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
    CheckInService -. "WebSocket STOMP" .-> HostConsole
    CheckInService -. "WebSocket STOMP" .-> StaffScanner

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

## 2. System Use Case Diagram

The Use Case Diagram defines interactions between key system actors (**Couple Host**, **Guest**, **Reception Staff**, **Administrator**, **AI Assistant**) and core system boundaries.

```mermaid
flowchart LR
    subgraph Actors
        Host["Couple (Host)"]
        Guest["Wedding Guest"]
        Staff["Reception Staff"]
        Admin["Platform Admin"]
        AI["AI Assistant (System)"]
    end

    subgraph InviteMe_System["InviteMe Platform Boundaries"]
        UC1["Create & Edit Wedding Page"]
        UC2["Import & Manage Guest List"]
        UC3["Generate Tokenized Guest Links/QRs"]
        UC4["View Live RSVP & Headcount Dashboard"]
        UC5["Arrange Drag-and-Drop Seating Chart"]
        UC6["View Gift Ledger & Export Data"]

        UC7["Open Personal Invitation"]
        UC8["Submit RSVP & Companion Details"]
        UC9["Send Gift Money via VietQR"]
        UC10["Write Digital Wish Note"]

        UC11["Scan Guest QR Code at Entry"]
        UC12["Lookup Assigned Table Number"]
        UC13["Register Walk-in Guest"]

        UC14["Draft Invitation Wording"]
        UC15["Generate AI Thank-You Message"]

        UC16["Manage System Templates & Users"]
        UC17["Monitor System Health & Analytics"]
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
    Host -. "Uses" .-> UC14
    Host -. "Uses" .-> UC15

    Admin --> UC16
    Admin --> UC17
```

---

## 3. Sequence Diagram 1: Tokenized Guest Invitation & RSVP Flow

This sequence details how a guest accesses a personalized invitation link, verifies token authenticity, submits RSVP data, and triggers an immediate update on the couple's dashboard.

```mermaid
sequenceDiagram
    autonumber
    actor Guest as Wedding Guest
    participant Frontend as Next.js Guest Web
    participant Gateway as Nginx Gateway
    participant Backend as Spring Boot API
    participant TokenSvc as Token Engine
    participant Cache as Redis Cache
    participant DB as PostgreSQL DB
    participant HostUI as Host Live Dashboard

    Guest->>Frontend: Click personalized link / Scan QR\n(?token=sha256_token_xyz)
    Frontend->>Gateway: GET /api/v1/invitations/view?token=sha256_token_xyz
    Gateway->>Backend: Forward Request
    Backend->>TokenSvc: Validate Token Entropy & Expiration
    TokenSvc->>Cache: Check cached guest session (token)
    alt Cache Miss
        TokenSvc->>DB: Query Guest by Token UUID
        DB-->>TokenSvc: Return Guest Record & Event Metadata
        TokenSvc->>Cache: Cache Guest Metadata (TTL 1 hour)
    end
    TokenSvc-->>Backend: Validated Guest Context (Name, MaxCompanions)
    Backend-->>Frontend: 200 OK + Customized Invitation Details

    Guest->>Frontend: Fill RSVP Form (Attending=YES, +1 Companion, Note="No seafood")
    Frontend->>Backend: POST /api/v1/rsvp/submit
    Backend->>DB: Save RSVP Status & Companion Count
    Backend->>Cache: Update Realtime Event Stats Counter
    Backend->>HostUI: WebSocket Broadcast (EVENT_RSVP_UPDATED)
    Backend-->>Frontend: 200 OK + Confirmation Ticket & Check-in QR Code
    Frontend-->>Guest: Render Digital Ticket with QR & Table Assignment Status
```

---

## 4. Sequence Diagram 2: Day-Of Venue QR Check-In & Realtime Sync Flow

This sequence illustrates the check-in process when a guest arrives at the wedding venue, scanned by reception staff, and immediately updated across all connected devices via WebSockets.

```mermaid
sequenceDiagram
    autonumber
    actor Guest as Arriving Guest
    actor Staff as Reception Staff
    participant ScannerApp as Staff Mobile PWA
    participant Backend as Spring Boot API
    participant WebSocket as SockJS / STOMP Broker
    participant DB as PostgreSQL DB
    participant Dashboard as Couple Host Dashboard

    Guest->>Staff: Present Digital Pass QR Code
    Staff->>ScannerApp: Scan QR Code with Camera
    ScannerApp->>Backend: POST /api/v1/checkin/scan { qrData: "TICKET-9921-X" }
    Backend->>DB: Fetch Guest & Seating Details by Ticket ID
    
    alt Guest Found & RSVP Confirmed
        Backend->>DB: UPDATE guest_checkin SET status='CHECKED_IN', checkin_time=NOW()
        DB-->>Backend: Check-in Success Record
        Backend->>WebSocket: Publish message to topic /topic/event/{id}/checkin
        WebSocket-->>Dashboard: Realtime push (Guest Checked In, Table #5)
        WebSocket-->>ScannerApp: Check-in OK + Display Table Name: "Bàn 5 - Bạn Cấp 3"
        ScannerApp-->>Staff: Display Green Confirmation Screen
        Staff-->>Guest: Welcome Guest & Direct to Table #5
    else Unregistered / Walk-in Guest
        Backend-->>ScannerApp: 404 Guest Not Found / Unassigned
        ScannerApp-->>Staff: Display Walk-in Prompt
        Staff->>ScannerApp: Enter Walk-in Name & Assign Quick Seat
        ScannerApp->>Backend: POST /api/v1/checkin/walkin
        Backend->>DB: Create Walk-in Guest Record
        Backend->>WebSocket: Broadcast Walk-in Event
    end
```

---

## 5. Entity Relationship Diagram (ERD)

Database Schema designed for PostgreSQL with primary keys, foreign keys, enums, and dynamic JSON document storage.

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
        date groom_name
        date bride_name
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

## 6. State Machine Diagram: Guest RSVP & Check-in Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Invited: Host imports guest list & generates token link
    
    Invited --> RSVP_Attending: Guest submits RSVP (YES)
    Invited --> RSVP_Declined: Guest submits RSVP (NO)
    Invited --> Pending: Deadline approaches without response

    Pending --> RSVP_Attending: Manual update / Follow-up RSVP
    Pending --> RSVP_Declined: Host marks declined

    RSVP_Attending --> Seated: Host assigns guest to table
    Seated --> CheckedIn: Reception staff scans QR code on wedding day
    
    RSVP_Declined --> [*]
    CheckedIn --> Completed: Event finishes, AI thank-you note sent
    Completed --> [*]
```
