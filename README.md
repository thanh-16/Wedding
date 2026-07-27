# InviteMe – Digital Wedding Invitation & Guest Management Platform

[![Capstone Project](https://img.shields.io/badge/Capstone-FA26SE080-blue.svg)](file:///docs/SRS_InviteMe_Specification.md)
[![Architecture](https://img.shields.io/badge/Architecture-Spring%20Boot%20%7C%20Next.js-green.svg)](file:///docs/architecture/system_diagrams.md)
[![ADRs](https://img.shields.io/badge/ADRs-4%20Records-purple.svg)](file:///docs/decisions/)

**InviteMe** (Nền tảng thiệp cưới điện tử và quản lý khách mời) is a mobile-first digital wedding platform designed for Vietnamese couples to automate invitation creation, track real-time RSVPs, manage drag-and-drop seating, streamline reception check-in, and leverage AI for personalized wedding wording.

---

## 📌 Project Overview

| Attribute | Details |
| :--- | :--- |
| **Project Code** | FA26SE080 (InviteMe / IVM) |
| **Supervisor** | Ms. Lê Thị Quỳnh Chi (`chiltq6@fe.edu.vn`) |
| **Tech Stack** | Java 21 (Spring Boot 3.x), Next.js 14 (TypeScript), PostgreSQL 16, Redis 7 |
| **Integrations** | Google Gemini LLM API, VietQR / PayOS Sandbox, WebSocket STOMP |

---

## 📚 Technical Documentation Index

All project documentation is located in the [`docs/`](file:///d:/Vibe%20coding/WEDDING/docs) directory:

1. **[Software Requirements Specification (SRS)](file:///d:/Vibe%20coding/WEDDING/docs/SRS_InviteMe_Specification.md)**
   - Problem Statement, Functional Requirements (FRs), Non-Functional Requirements (NFRs), User Permission Matrix.
2. **[System Architecture & Diagrams](file:///d:/Vibe%20coding/WEDDING/docs/architecture/system_diagrams.md)**
   - System Architecture Diagram, Use Case Model, ERD Data Model, Sequence Diagrams (RSVP Flow & Day-Of Check-In Flow), State Machine.
3. **Architectural Decision Records (ADRs)**:
   - [ADR-001: Technical Stack Selection (Spring Boot + Next.js + PostgreSQL + Redis)](file:///d:/Vibe%20coding/WEDDING/docs/decisions/ADR-001-tech-stack-architecture.md)
   - [ADR-002: Tokenized Guest Invitation Links & Stateless Auth Security](file:///d:/Vibe%20coding/WEDDING/docs/decisions/ADR-002-tokenized-rsvp-security.md)
   - [ADR-003: Integration of Google Gemini LLM API for AI Wording Assistant](file:///d:/Vibe%20coding/WEDDING/docs/decisions/ADR-003-ai-assistant-integration.md)
   - [ADR-004: WebSocket (STOMP/SockJS) for Real-Time RSVP & Check-In Dashboard](file:///d:/Vibe%20coding/WEDDING/docs/decisions/ADR-004-realtime-dashboard-websocket.md)

---

## 🛠 Project Structure

```
WEDDING/
├── FA26SE080_InviteMe-Digital Wedding Invitation and Guest Management_ChiLTQ6.docx
├── README.md
├── docs/
│   ├── SRS_InviteMe_Specification.md
│   ├── architecture/
│   │   └── system_diagrams.md
│   └── decisions/
│       ├── ADR-001-tech-stack-architecture.md
│       ├── ADR-002-tokenized-rsvp-security.md
│       ├── ADR-003-ai-assistant-integration.md
│       └── ADR-004-realtime-dashboard-websocket.md
└── scratch/
    ├── extract.ps1
    └── extracted_content.txt
```

---

## 🚀 Key Features

- 🎨 **Template Wedding Page Builder**: Create mobile-first wedding web pages with photos, love story, event schedule, and interactive map.
- ✉️ **Tokenized Guest Invitation Links**: Generate unique, secure links & QR codes for every guest to prevent link tampering.
- 📊 **Real-Time RSVP & Headcount Dashboard**: Track attendance, companion numbers (+1s), and dietary notes in real time.
- 🪑 **Drag-and-Drop Seating Chart**: Synced with RSVP responses to avoid table overbooking and seating chaos.
- 📱 **Day-Of Reception QR Check-In**: Instant staff QR code scanning at venue entry with live WebSocket dashboard updates.
- 🧧 **Digital Gift Book & VietQR Sandbox**: Allow guests to send congratulations wishes and gift money via bank QR codes.
- 🤖 **AI Content Assistant (Gemini)**: Auto-draft invitation wording and thank-you notes in formal, warm, or humorous tones.
