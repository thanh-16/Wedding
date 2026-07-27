# ADR-004: WebSocket (STOMP / SockJS) for Real-Time RSVP & Day-Of Reception Dashboard

## Status
**Accepted**

## Date
2026-07-27

## Context
During peak wedding reception check-in hours, multiple reception staff scan guest QR codes simultaneously at venue entry points while the couple host monitors table attendance on their dashboard.

Using traditional HTTP polling (e.g. fetching `/api/v1/checkin/list` every 3 seconds) creates server load spikes, battery drain on mobile staff devices, and noticeable display latency (3-5 seconds delay before table assignment updates on host screens).

## Decision
We decided to implement **Full-Duplex Realtime State Synchronization using WebSocket (STOMP protocol over SockJS fallback)** backed by **Redis Pub/Sub broker**:

1. **Protocols**: STOMP messaging over WebSocket with SockJS fallback for restrictive mobile network firewalls.
2. **Channel Topics**:
   - `/topic/event/{eventId}/rsvp`: Receives live guest RSVP updates.
   - `/topic/event/{eventId}/checkin`: Receives instant venue entry scan events.
   - `/topic/event/{eventId}/seating`: Receives drag-and-drop seating adjustments.
3. **Redis Pub/Sub Broker**: Allows multi-instance backend scaling by broadcasting WebSocket events across multiple application nodes.

## Alternatives Considered

### Alternative 1: Short Polling (HTTP GET every 2-5 seconds)
- **Pros**: Extremely simple implementation.
- **Cons**: High network traffic, server connection overhead, laggy reception desk UX.
- **Rejected**: Inefficient and unreliable for live event operations.

### Alternative 2: Server-Sent Events (SSE)
- **Pros**: Unidirectional server-to-client streaming over standard HTTP.
- **Cons**: Does not support full-duplex client messaging (staff scanner feedback); handling reconnection edge cases across mobile browsers requires custom logic.
- **Rejected**: STOMP over WebSocket provides a standardized publish/subscribe model across all client interfaces.

## Consequences

### Positive Consequences
- **Instant Synchronization**: Guest check-in updates reflect on host and staff screens in `< 300ms`.
- **Zero Double-Booking**: Reception staff immediately see if a guest code has already been checked in at another entrance.
- **Efficient Resource Usage**: Significantly reduced HTTP request overhead during peak reception hours.

### Negative / Trade-Off Consequences
- **Connection State Management**: Frontend apps must handle auto-reconnection logic when mobile connections drop.
- **Scaling Complexity**: Requires Redis Pub/Sub to sync messages across clustered backend instances.
