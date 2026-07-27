# InviteMe – Digital Wedding Invitation and Guest Management Platform
## Software Requirements Specification (SRS) & System Overview

> **Project Name**: InviteMe (Digital Wedding Invitation and Guest Management Platform)  
> **Abbreviation**: IVM  
> **Supervisor**: Ms. Lê Thị Quỳnh Chi  
> **Document Version**: 1.0.0  
> **Target Release**: Q3/2026  

---

## 1. Executive Summary & Problem Statement

### 1.1 Context & Background
In Vietnam, traditional wedding invitations are increasingly supplemented or replaced by digital invitations sent over instant messaging applications (Zalo, Messenger, Telegram). However, existing solutions rely heavily on static images, PDF files, or generic web forms. These solutions present major operational challenges for modern couples and their families:
- **Unstructured RSVP Tracking**: Guest responses are scattered across chat messages, making manual consolidation error-prone and chaotic.
- **Inaccurate Banquet Headcount**: Venue booking requires precise headcount. Guesswork leads to costly overbooking (paying for empty tables) or underbooking (insufficient food/seating).
- **Static Seating Charts**: Seating arrangements managed on spreadsheets or paper notebooks quickly break down when guests alter attendance at the last minute.
- **Loss of Gifts & Wishes**: Cash envelopes and physical paper guestbooks are easily lost, misplaced, or difficult to keep track of post-wedding.

### 1.2 Proposed Solution (InviteMe)
**InviteMe** is a centralized, mobile-first SaaS platform designed to transform wedding guest management through automation, real-time analytics, dynamic seating, interactive day-of venue check-in, and AI-assisted personalized communication.

Key highlights of InviteMe include:
1. **Dynamic Web Invitation Builder**: Customizable templates with photo galleries, love story timelines, interactive location maps, and personal guest URLs/QR codes.
2. **Interactive RSVP Engine**: Unique tokenized links per guest with companion count, dietary preferences, and automatic sync to the host dashboard.
3. **Smart Drag-and-Drop Seating Chart**: Synced with real-time RSVPs to flag unassigned guests or overloaded tables.
4. **Day-of Reception Operations**: QR code scanning at venue entry, instant table lookup, walk-in management, and digital gift book with VietQR/PayOS integration.
5. **AI Content Assistant**: LLM-driven wording generator for invitations and custom thank-you messages tuned by formal, warm, or humorous family tones.

---

## 2. System Architecture & Technology Stack

| Layer | Technology | Rationale |
| :--- | :--- | :--- |
| **Frontend Web (Hosts & Admins)** | Next.js 14+ (React, TypeScript, TailwindCSS, Dnd-Kit) | Server-side rendering (SSR), fast initial load, rich dynamic UI for drag-and-drop seating. |
| **Frontend Guest Pages** | Next.js (Mobile-First Web App) | Ultra-fast page render (< 1.5s), responsive, light bundle size for mobile browsers. |
| **Backend API Service** | Java 21, Spring Boot 3.x | Enterprise-grade stability, robust security model (Spring Security + JWT), RESTful APIs. |
| **Database** | PostgreSQL 16 | Relational data integrity, JSONB support for dynamic template configurations, full-text search. |
| **Cache & Realtime State** | Redis 7 | Token caching, session management, real-time WebSocket pub/sub state sync. |
| **Realtime Communication** | Spring WebSocket (STOMP / SockJS) | Instant live headcount and reception check-in updates across host consoles and staff devices. |
| **AI Integration** | Google Gemini API (Java SDK / REST) | Natural language wording generation for invitation cards and thank-you notes. |
| **Payment / Gift Sandbox** | VietQR / PayOS API | Dynamic QR generation for guest digital gift transfers with automatic transaction callback logging. |
| **DevOps & Hosting** | Docker, GitHub Actions, AWS / Vercel / Railway | Automated CI/CD pipelines, containerized deployment, isolated staging environments. |

---

## 3. User Roles & Permission Matrix

| Role | Description | Access Rights & Key Capabilities |
| :--- | :--- | :--- |
| **Couple (Host)** | Bride & Groom managing their specific wedding event. | Build wedding page, import guests, generate unique links/QRs, manage seating layout, view gift ledger, generate AI thank-you notes. |
| **Guest** | Invited relative, friend, or colleague. | Access personalized invitation link, submit RSVP, view venue map & schedule, check-in via QR at venue, send digital wishes & gifts. |
| **Reception Staff** | Venue helper/coordinator on wedding day. | Scan guest QR codes via mobile web scanner, perform table lookup, register walk-in guests, handle check-in overrides. |
| **Administrator** | System platform operator. | Manage user accounts, subscription plans, template gallery, audit content, view platform-wide analytics. |
| **AI Assistant** | Autonomous system module. | Generates tailored text suggestions based on user prompts, tone preferences, and relationship contexts. |

---

## 4. Detailed Functional Requirements

### 4.1 Module 1: Wedding Invitation Builder & Customization
- **FR-1.1**: The Couple can choose from a gallery of pre-designed wedding web templates (Classic, Modern, Minimalist, Rustic).
- **FR-1.2**: The Couple can edit template components: Hero banner, Bride & Groom bio, Love Story timeline, Event Schedule, Image Gallery, and Map Location.
- **FR-1.3**: The system must generate a publicly accessible, responsive web page for each published wedding event.

### 4.2 Module 2: Guest Management & Tokenized Link Engine
- **FR-2.1**: The Couple can bulk import guest lists via Excel/CSV (Full Name, Phone, Email, Category: Groom's family, Bride's family, Friends, Colleagues).
- **FR-2.2**: The system generates a unique, cryptographically secure tokenized link and QR code for each guest (e.g., `https://inviteme.app/e/wedding-2026?token=a8f9c1...`).
- **FR-2.3**: Personalized guest links auto-populate the guest's name and allowed companion limit upon opening.

### 4.3 Module 3: RSVP Engine & Headcount Dashboard
- **FR-3.1**: Guests can submit attendance status (Attending / Not Attending / Undecided), number of accompanying companions (+1s), and dietary restrictions/allergies.
- **FR-3.2**: The Couple can track real-time RSVP responses with automatic breakdown by guest group, attendance stats, and headcount totals.
- **FR-3.3**: Automatic SMS/Zalo/Email reminder notifications for guests who haven't RSVPed by the host-specified deadline.

### 4.4 Module 4: Drag-and-Drop Seating Chart Builder
- **FR-4.1**: The Couple can define venue layout geometry: tables (round, rectangular), capacity per table, stage location, and table names.
- **FR-4.2**: Interactive drag-and-drop interface syncing guest lists directly with table seats.
- **FR-4.3**: System alerts for table over-capacity, unassigned confirmed guests, or mismatched dietary requirement tables.

### 4.5 Module 5: Day-Of Venue Operations (QR Check-In & Digital Gift Book)
- **FR-5.1**: Guests receive a digital Pass Ticket with a QR code after confirming RSVP.
- **FR-5.2**: Reception Staff can scan guest QR codes using smartphone cameras to instantly complete check-in and display assigned table number.
- **FR-5.3**: Digital Gift Book module allowing guests to scan VietQR/PayOS QR code, write congratulations wishes, and record gift money directly into a private host ledger.
- **FR-5.4**: Walk-in guest registration for uninvited or last-minute attendees at the venue entrance.

### 4.6 Module 6: AI Content Assistant (LLM Integration)
- **FR-6.1**: Wording Assistant generates custom invitation text based on selected tone (Formal Vietnamese, Intimate/Warm, Funny/Playful, Traditional).
- **FR-6.2**: Personalized Thank-You Generator automatically crafts individual thank-you messages post-wedding based on attendance and gift status.

---

## 5. Non-Functional Requirements (NFRs)

### 5.1 Performance & Scalability
- **NFR-1**: Invitation web pages must load in `< 1.5 seconds` on mobile 3G/4G networks.
- **NFR-2**: The backend service must support up to `500 concurrent active users` during peak wedding check-in hours without degradation.
- **NFR-3**: Realtime WebSocket check-in latency must remain `< 300ms` between staff scanner and central dashboard.

### 5.2 Security & Data Privacy
- **NFR-4**: All HTTP communication must strictly enforce TLS 1.3 encryption (HTTPS).
- **NFR-5**: Guest invitation tokens must be unguessable (256-bit entropy SHA-256 tokens) to prevent unauthorized profile browsing.
- **NFR-6**: Financial data in the Gift Book sandbox must be isolated; actual money transfers occur directly between guest banking app and host account via VietQR standard payload.

### 5.3 Reliability & Availability
- **NFR-7**: System target availability is `99.5% uptime`.
- **NFR-8**: Daily automated PostgreSQL logical backups with 30-day point-in-time recovery (PITR).

---

## 6. Verification & Test Plan

1. **Unit & Integration Testing**: Spring Boot JUnit 5 + Mockito tests covering API endpoints, token verification, and seating capacity validation.
2. **E2E Automation**: Playwright tests covering Guest RSVP submission flow, Host template creation, and Receptionist QR check-in flow.
3. **Live Defense Demonstration Flow**: Interactive live demo during Capstone defense where judges scan real QR codes, trigger WebSocket updates, and test AI thank-you note generation.
