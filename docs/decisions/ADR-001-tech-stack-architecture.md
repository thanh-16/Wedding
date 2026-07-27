# ADR-001: Technical Stack Selection (Spring Boot 3.x, Next.js 14, PostgreSQL 16, Redis 7)

## Status
**Accepted**

## Date
2026-07-27

## Context
The InviteMe platform requires a robust, scalable, and responsive architecture capable of handling two distinct workloads:
1. **Public Guest-Facing Workload**: Mobile-first invitation web pages that must load instantly (< 1.5 seconds) on high-latency mobile networks during wedding invitations broadcast.
2. **Host & Staff Administration Workload**: Real-time management dashboards for drag-and-drop seating, live RSVP analytics, and fast reception desk QR code scanning.

The tech stack must support clear domain separation, high developer productivity, enterprise-level security for guest data, and effortless deployment.

## Decision
We decided to adopt a decoupled **Polyglot Monolith/Micro-Frontend Stack**:
- **Backend Core**: Java 21 with **Spring Boot 3.x**
- **Frontend App**: TypeScript with **Next.js 14 (App Router)**
- **Primary Database**: **PostgreSQL 16**
- **Cache & Realtime Message Broker**: **Redis 7**

## Alternatives Considered

### Alternative 1: Node.js (Express/NestJS) for Backend
- **Pros**: Single language (TypeScript) across both frontend and backend. Fast startup time.
- **Cons**: Lacks out-of-the-box enterprise ecosystem features provided by Spring Security and Spring Data JPA. Threading model requires extra care for CPU-intensive QR code generation and PDF exports.
- **Rejected**: Spring Boot provides superior long-term architectural structure, multi-threading stability, and robust security primitives.

### Alternative 2: Ruby on Rails / Django Monolith
- **Pros**: Rapid prototyping with server-side rendered HTML templates.
- **Cons**: Poor performance for interactive client-side features like drag-and-drop seating charts; higher server resource consumption under concurrent mobile web traffic.
- **Rejected**: Lacks the reactivity required for dynamic Next.js micro-interactions and mobile responsiveness.

### Alternative 3: MongoDB (Document Database)
- **Pros**: Flexible schema for storing varied wedding page widget structures.
- **Cons**: Core domain models (Guests, Tables, Seating Assignments, Payments) are deeply relational. Enforcing transactional integrity (ACID) across tables and seats would require manual client-side join logic.
- **Rejected**: PostgreSQL natively supports JSONB column types for flexible page configs while retaining rigid relational integrity for guest seating and RSVPs.

## Consequences

### Positive Consequences
- **Type Safety**: End-to-end type safety between API DTOs and Next.js React components.
- **Sub-Second Page Load**: Next.js Server-Side Rendering (SSR) delivers pre-rendered HTML for guest invitation links, achieving sub-1.5s load times.
- **Scalability**: Redis handles high-concurrency token lookups and WebSocket pub/sub messaging without stressing PostgreSQL.
- **Security**: Spring Security enforces strict Role-Based Access Control (RBAC) and OAuth2/JWT tokens.

### Negative / Trade-Off Consequences
- **Polyglot Complexity**: Developers must maintain proficiency in both Java (Spring Boot) and TypeScript/React (Next.js).
- **Deployment Footprint**: Requires running separate runtime environments (JVM container for backend, Node.js container or Vercel for frontend).

## References
- [SRS Specification Document](../SRS_InviteMe_Specification.md)
- [System Architecture Diagrams](../architecture/system_diagrams.md)
