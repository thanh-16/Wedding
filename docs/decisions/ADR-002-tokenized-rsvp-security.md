# ADR-002: Tokenized Guest Invitation Links & Stateless Auth Security

## Status
**Accepted**

## Date
2026-07-27

## Context
Traditional digital wedding invitation links often use simple sequential integer IDs in URLs (e.g. `inviteme.app/guest/102`). This design creates severe privacy and security risks:
- **Insecure Direct Object Reference (IDOR)**: Guests can easily change the ID in the URL to view or tamper with other guests' personal information, dietary requirements, or gift records.
- **Data Scraping**: Malicious actors could iterate IDs to harvest phone numbers, emails, and guest lists.

At the same time, asking guests to register an account with a password just to view a wedding invitation creates high user friction and ruins the guest experience.

## Decision
We decided to implement **256-bit Entropy Tokenized Public URLs with Stateless Token Authentication**:

1. **Token Generation**: When a guest is added to a wedding event, the system generates a cryptographically secure random token (UUIDv4 + HMAC SHA-256 seed) associated exclusively with that specific guest ID.
2. **Personalized Link Structure**:
   `https://inviteme.app/e/{event_slug}?token={guest_token_hash}`
3. **Guest Session Validation**:
   When the link is accessed, the frontend sends the token to `/api/v1/invitations/view`. The backend validates the token against Redis/PostgreSQL and returns a short-lived scoped JWT stored in HttpOnly session memory for subsequent RSVP API requests.
4. **Host & Staff Authentication**: Couple hosts and reception staff authenticate via standard JWT Bearer tokens with Role-Based Access Control (RBAC).

## Alternatives Considered

### Alternative 1: Public Unprotected Links + Guest Phone Number Verification
- **Pros**: Easy to remember URLs.
- **Cons**: Guests must enter their phone number on a landing page before viewing the invitation, creating unnecessary friction and privacy hesitation.
- **Rejected**: Too high friction for elderly guests.

### Alternative 2: Short 6-Character Alphanumeric Codes
- **Pros**: Easy to type manually if needed.
- **Cons**: Vulnerable to brute-force enumerations (6 characters alphanumeric = ~2 billion combinations, easily scanable).
- **Rejected**: Security risk for guest data leak.

## Consequences

### Positive Consequences
- **Zero Friction**: Guests open personalized invitation in 1 click without passwords or registration.
- **Zero IDOR Vulnerability**: Cryptographic token prevents unauthorized guessing or unauthorized access to other guests' data.
- **Instant Revocation**: Host can regenerate a token for a specific guest if a link is accidentally shared publicly.

### Negative / Trade-Off Consequences
- **Link Length**: URL parameters are longer (`token=a8f9c1...`).
- **QR Code Density**: Higher URL length requires slightly higher QR code version density (handled seamlessly by mobile cameras).
